class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.6/cratis-3.165.6-osx-arm64.tar.gz"
      sha256 "9bb59dacc6c460f1efdea94ee7d44148d55390eecc1429d1858232bea68ab060"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.6/cratis-3.165.6-osx-x64.tar.gz"
      sha256 "a9e2ff0ee85f3fb3a7de8b8bc999d4848223b94ff5867fd61191d757e5192f33"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.6/cratis-3.165.6-linux-arm64.tar.gz"
      sha256 "66a58cb62534bbb8838c949070fda323bd0a7550bbdd05cda6bc7ac6a6e5bbaf"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.6/cratis-3.165.6-linux-x64.tar.gz"
      sha256 "b729a4b85817824d04fecf68d6416fabda79245090de0964b4b76097e87c60eb"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
