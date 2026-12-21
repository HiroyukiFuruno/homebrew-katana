cask "katana-desktop" do
  version "0.22.51"
  sha256 "73149e52bae0b02cace63f84f986dbb3be1b9e75fb4202e0df54dc25d55f1d3c"

  url "https://github.com/HiroyukiFuruno/KatanA/releases/download/v0.22.51/KatanA-Desktop-0.22.51.dmg"
  name "KatanA Desktop"
  desc "Markdown viewer with live preview, Mermaid diagrams and syntax highlighting"
  homepage "https://github.com/HiroyukiFuruno/KatanA"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "KatanA Desktop.app"

  # Remove quarantine attribute (required for ad-hoc signed apps without Apple notarization)
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/KatanA Desktop.app"]
  end

  zap trash: [
    "~/Library/Caches/com.katana.desktop",
    "~/Library/Preferences/com.katana.desktop.plist",
  ]
end
