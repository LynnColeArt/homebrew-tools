cask "stick-man" do
  version "0.2.1"
  sha256 "8ea6d539f330e4c22ba6d4a288cfc514b7bbdefb33ae59453c29b5bf1941f388"

  url "https://github.com/LynnColeArt/stickman/releases/download/v#{version}/stick-man-#{version}-macos-arm64.zip"
  name "Stick Man"
  desc "3D modeler for building figures from points and branches"
  homepage "https://github.com/LynnColeArt/stickman"

  depends_on arch: :arm64
  depends_on formula: ["gtk+3", "librsvg", "shared-mime-info"]
  depends_on macos: :tahoe

  app "stick-man-#{version}-macos-arm64/Stick Man.app"
  binary "#{appdir}/Stick Man.app/Contents/MacOS/stick-man"

  caveats "This build is ad hoc signed. macOS Gatekeeper may block it from opening until a notarized build is available."
end
