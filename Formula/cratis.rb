class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.175.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.175.0/cratis-3.175.0-osx-arm64.tar.gz"
      sha256 "8753c6f4a50bdef8f8b5792ecd74879759c36db47f005de701c031684e75ab4c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.175.0/cratis-3.175.0-osx-x64.tar.gz"
      sha256 "1524b12bf94b356fe09df3295d54186f2cafc68f1808cfef1d252a5481e38f98"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.175.0/cratis-3.175.0-linux-arm64.tar.gz"
      sha256 "840090724dc5293b76df3970ec7fe9971bffcac79ad75ed247dc7345629b0e62"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.175.0/cratis-3.175.0-linux-x64.tar.gz"
      sha256 "b7bb65d13b03fa98db17d9b1f84f5fdbffae99ac7db9a90d5c50ef8d50e93d42"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
