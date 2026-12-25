cask "katana-desktop@0.22.8" do
  version "0.22.8"
  sha256 "d9b0715e4b59abddd7650b2337f25acce3a367f21d097f5a677ab66dde52658f"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.8/KatanA-Desktop-0.22.8.dmg"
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
