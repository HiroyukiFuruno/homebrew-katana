class KatanaDesktopAT02248 < Formula
  desc "Lightweight Markdown viewer with live preview, Mermaid diagrams, and syntax highlighting"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  version "0.22.48"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.48/KatanA-linux-x86_64.tar.gz"
  sha256 "78592b09098d5113b8a44c4036e03ab92a6a0e5b69458d6cf9dab3e207fb09e6"

  depends_on :linux

  link_overwrite "bin/katana-desktop"

  def install
    bin.install "KatanA" => "katana-desktop"
    bin.install "kdv-office-worker"
  end
end
