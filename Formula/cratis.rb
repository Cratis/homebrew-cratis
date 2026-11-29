class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.157.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.157.1/cratis-3.157.1-osx-arm64.tar.gz"
      sha256 "73979c5fecff19fdbb53d6e1ae9555cee034697e6d0aab47ef75102929e857c8"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.157.1/cratis-3.157.1-osx-x64.tar.gz"
      sha256 "5f2258f8a71631fd8a3f719cdac98fe4e558fff1a09ca6ef55b7a3d3247b6ed2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.157.1/cratis-3.157.1-linux-arm64.tar.gz"
      sha256 "f5d345d9a482410017cf9e99c86329a9f0b7adde55f4ff748d3d2d344d6bba66"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.157.1/cratis-3.157.1-linux-x64.tar.gz"
      sha256 "73df0df12ad30c964ab54478d925e55745798a39a8862275e9cd4cf9e1ac7a9b"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
