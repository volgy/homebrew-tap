cask "sigmund" do
  version "0.6.4"
  sha256 "0bd7c7cac38e1fccb32160b406c250420f6fac10121dcb004f3b230aeed546c3"

  url "https://github.com/volgy/sigmund/releases/download/v#{version}/sigmund-#{version}-macos-arm64.dmg"
  name "Sigmund"
  desc "Viewer for recorded complex I/Q signals"
  homepage "https://github.com/volgy/sigmund"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Sigmund.app"
  binary "#{appdir}/Sigmund.app/Contents/MacOS/sigmund-server"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-w", "com.volgy.sigmund.installer", "homebrew", "{{appdir}}/Sigmund.app"],
        must_succeed: false
  end
end
