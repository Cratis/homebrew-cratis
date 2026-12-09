class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.178.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.178.0/cratis-3.178.0-osx-arm64.tar.gz"
      sha256 "b62ee4fea085a0443a836eff29532c41a30f7f2e428ef07125f72df23b7e89a4"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.178.0/cratis-3.178.0-osx-x64.tar.gz"
      sha256 "4645bcff767cd35614e9ac927fdebdf0a38ecd07eac0b9654f53bcdc507ef655"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.178.0/cratis-3.178.0-linux-arm64.tar.gz"
      sha256 "6253ce84e5de088dd4383dce4bf66a0e22c3eb6837b5c4d8db8d5617bc8695a1"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.178.0/cratis-3.178.0-linux-x64.tar.gz"
      sha256 "3edc610757827c8a948ae63deab008115e7fbb6a7752b89159226dd1fb8276f7"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
