class KmlAT0204 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.20.4"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.4/kml-v0.20.4-aarch64-apple-darwin.tar.gz"
      sha256 "c6654f4c60b3c6c72ac5560a4c240aeeaabe42d37aaf69bbfea3dfd16a16f896"
    end
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.4/kml-v0.20.4-x86_64-apple-darwin.tar.gz"
      sha256 "781afb287f2eca92ecd509ee6683c42ae1850a12c90dd7e784452a39d269a8ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.4/kml-v0.20.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c504c51290a5ed21f8575379edd2e4401ac4db4c256ad52c6083101de3dae666"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
