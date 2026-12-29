class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.195.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.195.1/cratis-3.195.1-osx-arm64.tar.gz"
      sha256 "1eb2a86417bdefc7edf29a08fdbf9452717c797b22328c4360b435f214e34072"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.195.1/cratis-3.195.1-osx-x64.tar.gz"
      sha256 "e487b1d076b2d46626cf1ffa35426ee908e3b84af8607ae2eacb436171862a36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.195.1/cratis-3.195.1-linux-arm64.tar.gz"
      sha256 "43c931f21197af119b8a377a9e07448f783ac354fa510e733a0d5001fdb3805e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.195.1/cratis-3.195.1-linux-x64.tar.gz"
      sha256 "7385080921a860ffcd4f1e1d92333614a400beacdf51038806b6cf47c63c9763"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
