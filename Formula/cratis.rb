class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.13"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.13/cratis-3.165.13-osx-arm64.tar.gz"
      sha256 "fd8d5b0ece16667ceacc49e79bd4b583aef5abe300aacf0436f4baf241eb0629"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.13/cratis-3.165.13-osx-x64.tar.gz"
      sha256 "f53a85adc7ea2d9450265de148c28469d20495c1d438e7860adcad5c24071e9d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.13/cratis-3.165.13-linux-arm64.tar.gz"
      sha256 "effe46537d979b4f0e897fd6954ed009275f9024204cfbf9814a3d3ed8e7224b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.13/cratis-3.165.13-linux-x64.tar.gz"
      sha256 "2b898f7c5d902bdcdc0334c9afcdf9c4a101be4974eb38a89186c2b131e2ae67"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
