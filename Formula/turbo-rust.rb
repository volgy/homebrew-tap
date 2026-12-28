class TurboRust < Formula
  desc "Terminal IDE for Rust inspired by Turbo C++ 3.0 for DOS"
  homepage "https://github.com/volgy/turbo-rust"
  version "0.2.1"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-macos-arm64.tar.gz"
    sha256 "159a5bbfffb4f055c3ea3da39b6a19de8c4308354138d9e81cfa8f34340530e1"
  end

  on_linux do
    on_arm do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-linux-arm64.tar.gz"
      sha256 "d2f66a5e98150a412b04b2a0a538bffe98de271cd7daa4ccaac2fd043ab5de6a"
    end
    on_intel do
      url "https://github.com/volgy/turbo-rust/releases/download/v#{version}/turbo-rust-#{version}-linux-x86_64.tar.gz"
      sha256 "6346999a00d192124d4d8c3526b093a5566ad95f006fcff763badc2cf5e60b7e"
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
