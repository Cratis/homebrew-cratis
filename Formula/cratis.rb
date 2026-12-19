class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.184.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.184.0/cratis-3.184.0-osx-arm64.tar.gz"
      sha256 "bbd55106a0c53425e3a4c0d2780e5dea836b96cd6c4f1acded7502f610251432"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.184.0/cratis-3.184.0-osx-x64.tar.gz"
      sha256 "0b85bc80fd78ef307f927faf5c5a42b33222779a7cbd375a8da6f9f497ab5aad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.184.0/cratis-3.184.0-linux-arm64.tar.gz"
      sha256 "405078d46928b04cef89c15bf97b2b7f21e56bc595e60a268cee8e79e46f46b6"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.184.0/cratis-3.184.0-linux-x64.tar.gz"
      sha256 "cc4495bec8763033d54c4b0f38f3d7c7f36035f1e98eda186887911e8b6111ef"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
