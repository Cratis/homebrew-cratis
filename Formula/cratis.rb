class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.166.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.166.0/cratis-3.166.0-osx-arm64.tar.gz"
      sha256 "bf9e86aa1766ac9d9d7ce6ba3709a085eeacfa31aac8fb5a62574a39b5559feb"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.166.0/cratis-3.166.0-osx-x64.tar.gz"
      sha256 "960e2c4b13c6318c9006b44711d996906811be73eff5624e807259df1ca39549"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.166.0/cratis-3.166.0-linux-arm64.tar.gz"
      sha256 "aa220dd9467f43259e6692d1932ac27e3e43cb9e72b38f7005f12ac24b06b534"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.166.0/cratis-3.166.0-linux-x64.tar.gz"
      sha256 "3516c00effc6f4e331b12abb91fb3e0f3c812056037f173006a7119890bd523e"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
