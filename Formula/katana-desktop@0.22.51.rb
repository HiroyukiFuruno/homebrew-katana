class KatanaDesktopAT02251 < Formula
  desc "Markdown viewer with live preview and Mermaid diagrams"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.51/KatanA-linux-x86_64.tar.gz"
  version "0.22.51"
  sha256 "c8d773c390ffa6b5a9b828232fc83f45e9767332f64d8bb167cd0892400aa109"

  depends_on :linux

  link_overwrite "bin/katana-desktop"

  def install
    bin.install "KatanA" => "katana-desktop"
    bin.install "kdv-office-worker"
  end

  test do
    assert_path_exists bin/"katana-desktop"
    output = shell_output("#{bin}/kdv-office-worker 2>&1", 64)
    assert_match "KDV office worker usage error: workspace argument is missing", output
  end
end
