class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.20"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.20/cratis-3.165.20-osx-arm64.tar.gz"
      sha256 "9c97fffaf285f8199e6ba456566332a5894816fc5ebc8b726fd990f640a59b23"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.20/cratis-3.165.20-osx-x64.tar.gz"
      sha256 "d607d8bdf0c6f8085b083a50ca111beee11e4d0f2e1b2d6322476e4952fa85c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.20/cratis-3.165.20-linux-arm64.tar.gz"
      sha256 "4b8bee6fc528c69163330eab2eb09396cd518cf04d3805d8e814af084494fb5a"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.20/cratis-3.165.20-linux-x64.tar.gz"
      sha256 "564f51927c9f6f961f3bf0ec8326408688e2661847d278236607e0194f9475f1"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
