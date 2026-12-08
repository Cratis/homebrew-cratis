class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.173.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.173.0/cratis-3.173.0-osx-arm64.tar.gz"
      sha256 "b4cdc5b8d210da398af05aeb94ec9cdf45a62c2f1804803f22b424fe845b5f30"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.173.0/cratis-3.173.0-osx-x64.tar.gz"
      sha256 "0b608d3114c051346be1117819fd8d6ddc50a1a7582edfae7712e6cf820e7312"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.173.0/cratis-3.173.0-linux-arm64.tar.gz"
      sha256 "9e466cfd53269549289de797563474e87aca410663b891df03430f289c69c0f8"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.173.0/cratis-3.173.0-linux-x64.tar.gz"
      sha256 "28cd6e4abfa025a972ec7f505595f0c8eea40cbf84b1525dd150bb9cc169f499"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
