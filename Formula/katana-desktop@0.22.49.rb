class KatanaDesktopAT02249 < Formula
  desc "Lightweight Markdown viewer with live preview, Mermaid diagrams, and syntax highlighting"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  version "0.22.49"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.49/KatanA-linux-x86_64.tar.gz"
  sha256 "e9818f80fd533fd82c09620b9ceb20b6b1004b649ad2a02ba34b6dfee5ac9ede"

  depends_on :linux

  link_overwrite "bin/katana-desktop"

  def install
    bin.install "KatanA" => "katana-desktop"
    bin.install "kdv-office-worker"
  end
end
