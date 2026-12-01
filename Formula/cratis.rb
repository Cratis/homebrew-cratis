class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.17"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.17/cratis-3.165.17-osx-arm64.tar.gz"
      sha256 "2eeab951e3d9cbccb565beebb379659b87d064bc4589f844bf6cbd11308fca2e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.17/cratis-3.165.17-osx-x64.tar.gz"
      sha256 "11aedba0046b43fc67096933e90b197e636353775d314bfc91a0c72506108c98"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.17/cratis-3.165.17-linux-arm64.tar.gz"
      sha256 "ec87b89335b2992a2291d25aec28286a7ccd85c49a93b3eff264b19b74b11736"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.17/cratis-3.165.17-linux-x64.tar.gz"
      sha256 "88fbe394f348bea6aba3f536a3ef240b2eb1bc32cfff0a1ce1f9a11342a21da0"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
