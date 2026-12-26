class KmlAT0205 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.20.5"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.5/kml-v0.20.5-aarch64-apple-darwin.tar.gz"
      sha256 "148145455c026ada8c18e7d77d29157ac09ed02eb058e5b5ee0baddf038791a6"
    end
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.5/kml-v0.20.5-x86_64-apple-darwin.tar.gz"
      sha256 "9c6e7722062c5c459a3e3f2f74223a0f150ca89d9ad58a13fb43eb783d733ec1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.5/kml-v0.20.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9df8fcbcc57e07b3af1c0b6882361ea079099d6236fd1e34b1755b7593cbd177"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
