cask "sigmund" do
  version "0.6.5"
  sha256 "ae5f8cc40193400c10f99c33adfea41d1c7cd678467d1ff6207c24504e8ba22f"

  url "https://github.com/volgy/sigmund/releases/download/v#{version}/sigmund-#{version}-macos-arm64.dmg"
  name "Sigmund"
  desc "Viewer for recorded complex I/Q signals"
  homepage "https://github.com/volgy/sigmund"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  # About Sigmund reads this marker to offer `brew upgrade --cask sigmund`
  # instead of a DMG download. Set it while staging because macOS can block
  # extended attribute writes after the app moves into Applications.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-w", "com.volgy.sigmund.installer", "homebrew", "{{staged_path}}/Sigmund.app"],
        must_succeed: false
  end

  app "Sigmund.app"
  binary "#{appdir}/Sigmund.app/Contents/MacOS/sigmund-server"
end
