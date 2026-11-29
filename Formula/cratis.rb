class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.157.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.157.2/cratis-3.157.2-osx-arm64.tar.gz"
      sha256 "8b68eda8f00676f5e2d9105ee5addb5f4e0bf33b9b0a6aeb454603695b8a6cd3"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.157.2/cratis-3.157.2-osx-x64.tar.gz"
      sha256 "a3d11e3b92c56e5e1e669673a994ca17357ba75c96ce814ec456b974030ddd86"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.157.2/cratis-3.157.2-linux-arm64.tar.gz"
      sha256 "aab6d6967d57a9ef17c521770015e9967c97bfd2c3ae8697443d296e17e07c35"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.157.2/cratis-3.157.2-linux-x64.tar.gz"
      sha256 "0acd0e8c0640148b9c076f68dfb5b10744294417f7f4ba80f3b5751d57bee980"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
