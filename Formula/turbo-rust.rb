class TurboRust < Formula
  desc "Terminal IDE for Rust inspired by Turbo C++ 3.0 for DOS"
  homepage "https://github.com/volgy/turbo-rust"
  version "0.1.0"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-macos-arm64.tar.gz"
    sha256 "96b417bc78de4ba6e25c6f79ccc0b83afb6624601d6eaf9be822cf7d122d3db7"
  end

  on_linux do
    on_arm do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-linux-arm64.tar.gz"
      sha256 "0128f5c98d13abacdc955b1c26053e5a1fa235eada837a0b95845b7e6ef9d551"
    end
    on_intel do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-linux-x86_64.tar.gz"
      sha256 "6b99621e3913968caae0350c6ac952b91312af0a5fcc013b26a1b8b20dd68b5c"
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
