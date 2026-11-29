class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.156.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.156.0/cratis-3.156.0-osx-arm64.tar.gz"
      sha256 "773395cd31ad8d6b88259d76f95d54bd702dc58af50c26b340045bee977a55ae"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.156.0/cratis-3.156.0-osx-x64.tar.gz"
      sha256 "e8b7eec34651574feba74988479c22c3f1b8d33df8e6d1c863d52eeac50581f7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.156.0/cratis-3.156.0-linux-arm64.tar.gz"
      sha256 "d42e286bf196cf6561c655550af6f2e79a74703cd3b8dd18ffa86f10f58ab4ee"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.156.0/cratis-3.156.0-linux-x64.tar.gz"
      sha256 "b2c3571c32f699e445819d6a459490f063cffcc7cbc2a289d7fc15b37f26374f"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
