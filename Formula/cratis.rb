class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.26"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.26/cratis-3.165.26-osx-arm64.tar.gz"
      sha256 "58eb272bc33139360d43306195adbac052a94df10f69949fafa2512e627570ca"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.26/cratis-3.165.26-osx-x64.tar.gz"
      sha256 "3ea875378851668826f12b1467a03ae3e48e16297bb90841dfbde4b69efc07f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.26/cratis-3.165.26-linux-arm64.tar.gz"
      sha256 "6e96b75d03f20c976b8e5a1a01b10d78c608e2658f48a0e1c4f156e837d45f76"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.26/cratis-3.165.26-linux-x64.tar.gz"
      sha256 "0b4b17f27de6f932875d4a9e77354158e8afa303d497fb0f6218afa890944526"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
