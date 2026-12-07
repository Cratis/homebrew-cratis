class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.169.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.169.0/cratis-3.169.0-osx-arm64.tar.gz"
      sha256 "ccea8e877d50eed90c1e4780d1ef37e7649bb56476d35d3d64e07db46c1343fd"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.169.0/cratis-3.169.0-osx-x64.tar.gz"
      sha256 "a6066e12a5afd4db70a8eee8bc2973c150f02b4b5c5e8752581f876cf4626243"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.169.0/cratis-3.169.0-linux-arm64.tar.gz"
      sha256 "686c5a367224ea9768a12c12496276d8ea588b3408bbbe6eb6d0d74b95624c4e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.169.0/cratis-3.169.0-linux-x64.tar.gz"
      sha256 "a2c25f139bb67b7a2fb92453a64b8c42133a59dad384aa9de7af2780eeb202f8"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
