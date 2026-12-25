cask "katana-desktop@0.22.49" do
  version "0.22.49"
  sha256 "486571503965f73b4dd656ef6ecf20a190e45d1c19df9e9f79f5396a27006a1d"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.49/KatanA-Desktop-0.22.49.dmg"
  name "KatanA Desktop"
  desc "Markdown viewer with live preview, Mermaid diagrams and syntax highlighting"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"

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
