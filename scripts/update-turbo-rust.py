"""Generate the formula from the latest stable release. Run at the tap root."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile

REPO = "volgy/turbo-rust"
FORMULA = Path("Formula/turbo-rust.rb")
PLATFORMS = ("macos-arm64", "linux-arm64", "linux-x86_64")


def render(version, hashes):
    return f'''class TurboRust < Formula
  desc "Terminal IDE for Rust inspired by Turbo C++ 3.0 for DOS"
  homepage "https://github.com/volgy/turbo-rust"
  version "{version}"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    url "https://github.com/volgy/turbo-rust/releases/download/v#{{version}}/turbo-rust-#{{version}}-macos-arm64.tar.gz"
    sha256 "{hashes["macos-arm64"]}"
  end

  on_linux do
    on_arm do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{{version}}/turbo-rust-#{{version}}-linux-arm64.tar.gz"
      sha256 "{hashes["linux-arm64"]}"
    end
    on_intel do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{{version}}/turbo-rust-#{{version}}-linux-x86_64.tar.gz"
      sha256 "{hashes["linux-x86_64"]}"
    end
  end

  def install
    bin.install "turbo-rust"
    doc.install "RELEASE-NOTES.md"
  end

  def caveats
    <<~EOS
      Install Rust and Cargo to build projects. For optional source navigation
      and debugging, install rust-analyzer and lldb-dap.
    EOS
  end

  test do
    assert_equal "turbo-rust #{{version}}", shell_output("#{{bin}}/turbo-rust --version").strip
  end
end
'''


def update():
    release = json.loads(subprocess.check_output(["gh", "api", f"repos/{REPO}/releases/latest"]))
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise SystemExit("Expected a stable vX.Y.Z release")
    version = tag[1:]
    if FORMULA.exists():
        old = re.search(r'  version "([0-9.]+)"', FORMULA.read_text())[1]
        if tuple(map(int, old.split("."))) >= tuple(map(int, version.split("."))):
            print("Formula already at or above", tag)
            return
    assets = {asset["name"]: asset for asset in release["assets"]}
    hashes = {}
    with tempfile.TemporaryDirectory() as tmp:
        subprocess.run(["gh", "release", "download", tag, "--repo", REPO, "--dir", tmp,
                        "--pattern", "SHA256SUMS", "--pattern", "*.tar.gz"], check=True)
        sums = (Path(tmp) / "SHA256SUMS").read_text(encoding="ascii").splitlines()
        for platform in PLATFORMS:
            name = f"turbo-rust-{version}-{platform}.tar.gz"
            digest = hashlib.sha256((Path(tmp) / name).read_bytes()).hexdigest()
            if assets[name]["digest"] != f"sha256:{digest}" or f"{digest}  {name}" not in sums:
                raise SystemExit(f"Checksum mismatch for {name}")
            hashes[platform] = digest
    FORMULA.parent.mkdir(exist_ok=True)
    FORMULA.write_text(render(version, hashes), encoding="utf-8")
    print("Updated", FORMULA, "to", tag)


if __name__ == "__main__":
    update()
