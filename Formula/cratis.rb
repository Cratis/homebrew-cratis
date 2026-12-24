class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.193.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.2/cratis-3.193.2-osx-arm64.tar.gz"
      sha256 "81b983ff64ecdc7ba3239b01fe5f228760aca104397dbb529c370062544afd99"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.2/cratis-3.193.2-osx-x64.tar.gz"
      sha256 "be405462232084a2fb3ac6c12af92023c0271e68dab6990f73314dab2bc7f06b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.2/cratis-3.193.2-linux-arm64.tar.gz"
      sha256 "601de6ce8eb345db819c0b41a64d357a819286263f8e257dfa48dfe09dc2556d"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.2/cratis-3.193.2-linux-x64.tar.gz"
      sha256 "b0edae8fd34f2179ac5d879bc283514b526a093c8d977db36d17522d4de93be4"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
