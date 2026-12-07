class KatanaDesktopAT02250 < Formula
  desc "Lightweight Markdown viewer with live preview, Mermaid diagrams, and syntax highlighting"
  homepage "https://github.com/HiroyukiFuruno/KatanA"
  version "0.22.50"

  url "https://github.com/HiroyukiFuruno/KatanA/releases/download/v0.22.50/KatanA-linux-x86_64.tar.gz"
  sha256 "b32f77e44d2c9d43ef13c5a31aef706e21f95dc238544cbe32e98bd8dcd598e3"

  depends_on :linux

  link_overwrite "bin/katana-desktop"

  def install
    bin.install "KatanA" => "katana-desktop"
    bin.install "kdv-office-worker"
  end
end
