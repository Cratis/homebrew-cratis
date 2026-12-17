class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.182.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.182.0/cratis-3.182.0-osx-arm64.tar.gz"
      sha256 "a149e63ec21212c020ec5c7598262f830c0bb24fa3d3aa9751318a8846c68d40"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.182.0/cratis-3.182.0-osx-x64.tar.gz"
      sha256 "30555bcf675e67207dbdbbb0e6d00dca44b9679ffaa8c66b4a54f4c8cac773e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.182.0/cratis-3.182.0-linux-arm64.tar.gz"
      sha256 "5767ad41e7d41074e3f37b9be3d5e49d8e0ee49fd92f4566f75db23a00c14e03"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.182.0/cratis-3.182.0-linux-x64.tar.gz"
      sha256 "c02da4981a3e9438f57d7fc70e953dce1a331aeefb1f5afee7753b1592b1a844"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
