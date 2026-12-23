class Intelli < Formula
  desc "Local-first administration agent (Rystem.Intelli)"
  homepage "https://github.com/KeyserDSoze/Rystem.Intelli"
  version "0.0.18"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.18/intelli-0.0.18-darwin-arm64.tar.gz"
      sha256 "bfce2f2d262c68f4ecb014f06ccd7ece91683c111e168fda4d9e6e5ed9820008"
    end
    on_intel do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.18/intelli-0.0.18-darwin-amd64.tar.gz"
      sha256 "f5aed3c4aa8b1871f7f6a162d73489f9571c850f1e7e75344c7237772d3975b4"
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
