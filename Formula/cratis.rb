class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.187.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.2/cratis-3.187.2-osx-arm64.tar.gz"
      sha256 "e1e60b2dffe0cd64fce7f02c8edc5ceff1ba8e4c3aa67ad6d78f525ff8b597e0"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.2/cratis-3.187.2-osx-x64.tar.gz"
      sha256 "033fa732f5088cecfb3fa3b6a2cc6c44c815c5d0b824c17d97baf42ebc910dc7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.2/cratis-3.187.2-linux-arm64.tar.gz"
      sha256 "4537b23850363bfc200210e73a91b23a2954bd91126c7568440843edb0404fe9"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.2/cratis-3.187.2-linux-x64.tar.gz"
      sha256 "c897cb6f26b39424d2d4fa7a00b372a47f37ecb01d925a66535673e0ac34a19f"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
