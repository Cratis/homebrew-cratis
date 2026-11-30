class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.10"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.10/cratis-3.165.10-osx-arm64.tar.gz"
      sha256 "beb155c6bf58d063566c01434111cd5cc79c320b2ef53c6fde3ab88dbdb56f05"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.10/cratis-3.165.10-osx-x64.tar.gz"
      sha256 "2ad896b7a21f22365a598de68b7388a56eaf5012625fc683809f8d1aed522181"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.10/cratis-3.165.10-linux-arm64.tar.gz"
      sha256 "473afed37553a5bfea16d858c42c610b0c44917cd05e706ff05aa7bf6823a861"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.10/cratis-3.165.10-linux-x64.tar.gz"
      sha256 "f0eba9c594e357b3965427fa87825ce5b583ee4c648733d9252980d7b3fb41eb"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
