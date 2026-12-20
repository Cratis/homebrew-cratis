class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.185.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.185.1/cratis-3.185.1-osx-arm64.tar.gz"
      sha256 "e586f6473b8a88c341be2dad4c66be09cfce879e097ac5a9a75b71b595c00a97"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.185.1/cratis-3.185.1-osx-x64.tar.gz"
      sha256 "01310cda9df2e0ac25175e3dbaa1422818bf64af7ab5a81e1418ecd822d189eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.185.1/cratis-3.185.1-linux-arm64.tar.gz"
      sha256 "55589794ecdd193660ff70f7c8f357e61cfa969d8fe92fe3164fce06f0ea72db"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.185.1/cratis-3.185.1-linux-x64.tar.gz"
      sha256 "79ab19643353a42ba25cd1ffcf529d37ed7a14560771b9ce51fdf63c60417750"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
