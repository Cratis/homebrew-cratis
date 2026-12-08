class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.176.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.176.0/cratis-3.176.0-osx-arm64.tar.gz"
      sha256 "4adad19f8d26d4c686f17dbd5fe2dff077c6e8c13b1423448e15dec446d2b862"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.176.0/cratis-3.176.0-osx-x64.tar.gz"
      sha256 "497c80d73ad642f5be5dab342d6f71fbc857241b059d28f17e5f7c73f11c6cd8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.176.0/cratis-3.176.0-linux-arm64.tar.gz"
      sha256 "84569d752d820c889154ab347eeb4550fe933394ba2532c079a29db9b15321e2"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.176.0/cratis-3.176.0-linux-x64.tar.gz"
      sha256 "ba9d3b0930e3767e20214256b786f1dda2736549e889a72be01823f6d2a9b4dc"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
