class Intelli < Formula
  desc "Local-first administration agent (Rystem.Intelli)"
  homepage "https://github.com/KeyserDSoze/Rystem.Intelli"
  version "0.0.15"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.15/intelli-0.0.15-darwin-arm64.tar.gz"
      sha256 "0532c37d9ae44c9ec0ce84116bad2c31624140aba9947988e78a13cf25309ef3"
    end
    on_intel do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.15/intelli-0.0.15-darwin-amd64.tar.gz"
      sha256 "51cec7ca5803c4b123e4cda2fb17d4295064a847778d9aa05feb6eb79da8a43f"
    end
  end

  def install
    bin.install "intelli"
    bin.install_symlink "intelli" => "rystem"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/intelli --version")
  end
end
