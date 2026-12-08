class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.171.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.171.0/cratis-3.171.0-osx-arm64.tar.gz"
      sha256 "e3fe37ee1a83f95e85936f951f1987b3f65caae772b8336b1f9f324ca84ca6eb"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.171.0/cratis-3.171.0-osx-x64.tar.gz"
      sha256 "50746ce69fdee97feea42a04d908ff984a8c05a7510e469a630f85f0ee433bb1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.171.0/cratis-3.171.0-linux-arm64.tar.gz"
      sha256 "4f05c331191dc8392a249935c29849640fad3971aedf32f15bf0a8fd9d98a84d"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.171.0/cratis-3.171.0-linux-x64.tar.gz"
      sha256 "ff89f6ce427eba0d2d5803fbdb9b8d30f9b592c7c0c7cb4baff0307396733890"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
