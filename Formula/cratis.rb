class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.187.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.3/cratis-3.187.3-osx-arm64.tar.gz"
      sha256 "5ab09f60e7dc9c8c7248ea7a0020e24254a1469dc8795dfa4ec9acf077f76bc5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.3/cratis-3.187.3-osx-x64.tar.gz"
      sha256 "a754884ca0d51415175de43e10edd13d2e5d2038e42bb6bdd6e5c19291d18de0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.3/cratis-3.187.3-linux-arm64.tar.gz"
      sha256 "b5aed97afa82dd93a58f55bfdf962ae8af3fa96e68134d7784fc7dee35ef6ef2"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.3/cratis-3.187.3-linux-x64.tar.gz"
      sha256 "309697660c4f813985a5abc55c838298d07973a049bd7df93ecc79f201800f35"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
