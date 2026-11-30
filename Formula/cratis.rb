class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.4/cratis-3.165.4-osx-arm64.tar.gz"
      sha256 "086f12c2e4d5e900b86dbd7432c5ce426e165bebe8c088f91e7b19a5fda13f7c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.4/cratis-3.165.4-osx-x64.tar.gz"
      sha256 "f40fe61d9a6510f7bed8e990962c71d1ed1ffce4566f9990bfd81a4649912170"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.4/cratis-3.165.4-linux-arm64.tar.gz"
      sha256 "55423d0af27fc8743bd05ca9081ae3fe2479a18285bac2b2b54d14faa4b85333"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.4/cratis-3.165.4-linux-x64.tar.gz"
      sha256 "9838cebcbb9af2053aa8afccb327d84e3dde34b3181eb82ac57a273de5780f54"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
