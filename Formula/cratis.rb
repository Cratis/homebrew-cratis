class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.155.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.155.3/cratis-3.155.3-osx-arm64.tar.gz"
      sha256 "589964083a939b540162a8616f777ec2bf4898d4c988f9a7edce5617fd232a22"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.155.3/cratis-3.155.3-osx-x64.tar.gz"
      sha256 "cf742b47a72d9e31ab1a6cb2edfe02615f17a1272cd7b47627b06f4978ebcd3f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.155.3/cratis-3.155.3-linux-arm64.tar.gz"
      sha256 "8e04dea392852ec7c03fc4c64dd94c1dc7a9cac43d57126c8ee7f41ad7bbf7eb"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.155.3/cratis-3.155.3-linux-x64.tar.gz"
      sha256 "df625d616223e915ea8ff482eca71f049e6fa26ec47d57706944b44e54ba6565"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
