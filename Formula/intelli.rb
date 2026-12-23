class Intelli < Formula
  desc "Local-first administration agent (Rystem.Intelli)"
  homepage "https://github.com/KeyserDSoze/Rystem.Intelli"
  version "0.0.17"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.17/intelli-0.0.17-darwin-arm64.tar.gz"
      sha256 "3170af8095d18ce39209f7ce3ab32a2a9067c102d24a9e1639de93f81d34871e"
    end
    on_intel do
      url "https://github.com/KeyserDSoze/Rystem.Intelli/releases/download/v0.0.17/intelli-0.0.17-darwin-amd64.tar.gz"
      sha256 "7871247230a3af7f8a076d471cfe949082daf90ae1a5d2ae628e8b52a274894b"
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
