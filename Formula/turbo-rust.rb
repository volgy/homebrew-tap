class TurboRust < Formula
  desc "Terminal IDE for Rust inspired by Turbo C++ 3.0 for DOS"
  homepage "https://github.com/volgy/turbo-rust"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-macos-arm64.tar.gz"
    sha256 "89b9c4b3a3586d426b4c21b38610924327f9be0748d5f22a40e080abd90298ac"
  end

  on_linux do
    on_arm do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-linux-arm64.tar.gz"
      sha256 "cc4dfb506ccdaab49842c47976b1d6e8e8302bf9fe38ca3f66cc2ea633d4b86e"
    end
    on_intel do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-linux-x86_64.tar.gz"
      sha256 "e14bc449f897475bacd617b32c3ecaf608cd9641c5f4ced8cfab3acff9a92fa1"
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
    assert_equal "turbo-rust #{version}", shell_output("#{bin}/turbo-rust --version").strip
  end
end
