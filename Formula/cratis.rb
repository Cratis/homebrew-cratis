class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.187.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.0/cratis-3.187.0-osx-arm64.tar.gz"
      sha256 "5037ae3a5392221ff129a51378d5c4f984e9323fcbd08ffe06cb6dcb473e4d0b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.0/cratis-3.187.0-osx-x64.tar.gz"
      sha256 "734ddae356cb68d72f6ae7ea9f6fc029cdbdf48af6af92d4adb1b2a90054787e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.0/cratis-3.187.0-linux-arm64.tar.gz"
      sha256 "72d2381e954321a5ef8b67b622daa6048da99b982606441679b91d287f4d1720"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.0/cratis-3.187.0-linux-x64.tar.gz"
      sha256 "2de75210828ba6edc0096c2406bf3e3cf2719fbc35faeadbaaaa48dad583185d"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
