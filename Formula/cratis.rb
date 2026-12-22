class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.191.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.191.0/cratis-3.191.0-osx-arm64.tar.gz"
      sha256 "359e4f091b72ebc0672a25027f5908d81a2f530048335f71aa54a04dd08898b5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.191.0/cratis-3.191.0-osx-x64.tar.gz"
      sha256 "b2221b9c803b21c2968c97e07c3ce6468790316dc8f6a7542021a96b460bca6b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.191.0/cratis-3.191.0-linux-arm64.tar.gz"
      sha256 "9367b9c97921499c3621864c70e072cef5ca323721c12dce5c113fc2eba49c86"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.191.0/cratis-3.191.0-linux-x64.tar.gz"
      sha256 "7bb528a301eb17febccc1d9b0aa4f9409debaae40adc4f74c9c56ad8be6b1a52"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
