cask "katana-desktop" do
  version "0.22.52"
  sha256 "92ae4e227fb3884ee140f3eccc5aea3af2df411f860e536cdd541c8637fdf955"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.52/KatanA-Desktop-0.22.52.dmg"
  name "KatanA Desktop"
  desc "Markdown viewer with live preview, Mermaid diagrams and syntax highlighting"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"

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
