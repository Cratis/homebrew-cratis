class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.21"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.21/cratis-3.165.21-osx-arm64.tar.gz"
      sha256 "277a6d1785c03b916931c5e85397802c4ae587afe9024f92ec75487f2fb782d4"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.21/cratis-3.165.21-osx-x64.tar.gz"
      sha256 "3371a291385a3985cf50407a8393445687c8519a07ebfb6035696fe6110ad310"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.21/cratis-3.165.21-linux-arm64.tar.gz"
      sha256 "dc9a1fb649acb3a0d9f55bb897f7f803191c1d09587905e0652ef122596a4bf7"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.21/cratis-3.165.21-linux-x64.tar.gz"
      sha256 "99098861155e9c342bb72b22ca75569222fa393d27c31fedbfeac5588f867013"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
