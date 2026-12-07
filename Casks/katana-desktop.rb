cask "katana-desktop" do
  version "0.22.50"
  sha256 "e52b7821528ded0546c9be83d6d9a04957f2162dd1b18616d510085f8c94c1b2"

  url "https://github.com/HiroyukiFuruno/KatanA/releases/download/v0.22.50/KatanA-Desktop-0.22.50.dmg"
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
