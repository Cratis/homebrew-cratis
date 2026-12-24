class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.192.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.192.0/cratis-3.192.0-osx-arm64.tar.gz"
      sha256 "ee61e6fa6a8b3303fe0077bf5524b269846cd30393ecf07ad33d485f7f9df636"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.192.0/cratis-3.192.0-osx-x64.tar.gz"
      sha256 "b9ffe5b521d7418c42c77e48a8635161830a13ae6ed47c3b3828b502e0aba1c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.192.0/cratis-3.192.0-linux-arm64.tar.gz"
      sha256 "ac309a97dae62845dd75ba53cc762cd0648ebcc9cf9b68b64a40fa235c0ea10b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.192.0/cratis-3.192.0-linux-x64.tar.gz"
      sha256 "234eb011bbcebf27c3b3c46fee83000193f3c646616a1b6ea3d19e51fe8e1a1d"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
