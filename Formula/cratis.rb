class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.25"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.25/cratis-3.165.25-osx-arm64.tar.gz"
      sha256 "51a3f6fd205238fba9248166dbabbc35a8e012cd433910d8c69a85b93104de80"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.25/cratis-3.165.25-osx-x64.tar.gz"
      sha256 "1e01afe0747ece3e12c0ae6231c4bdc735ada4d86220017ed01d9fb6f34972d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.25/cratis-3.165.25-linux-arm64.tar.gz"
      sha256 "9ab647f77f9296823fddf963791579b01469202b1bdf1866f629a6ad14249789"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.25/cratis-3.165.25-linux-x64.tar.gz"
      sha256 "d7fa9fb141a0b86bc8f1be130c32e0aab22c11a3f3117251ec9943686bc68dcc"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
