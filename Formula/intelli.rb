class Intelli < Formula
  desc "Local-first administration agent (Rystem.Intelli)"
  homepage "https://github.com/KeyserDSoze/Rystem.Intelli"
  version "0.0.16"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.16/intelli-0.0.16-darwin-arm64.tar.gz"
      sha256 "0c0c7dc733707f64b5d4ff22365e61726251bd68678885e8fca6fc3fd9ca07d1"
    end
    on_intel do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.16/intelli-0.0.16-darwin-amd64.tar.gz"
      sha256 "70b5071b76995492880e63186b34b2120165064649e014c46b8c7cff6e08596f"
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
