class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.24"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.24/cratis-3.165.24-osx-arm64.tar.gz"
      sha256 "d9043fa631ad4522042a82bea7ce9e9c9baa274542ba02e5b318ecf8b6596c0c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.24/cratis-3.165.24-osx-x64.tar.gz"
      sha256 "9e5939f3c78d97523cbad4a603f15110b5611428aa61ca3d6e199d427f16ebdf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.24/cratis-3.165.24-linux-arm64.tar.gz"
      sha256 "2f0eaaba778727f8e3cc2e162c6d7f199163ea32f1d17691bedffff70dba37bc"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.24/cratis-3.165.24-linux-x64.tar.gz"
      sha256 "babb1fea016d0c3c85a57c8dd9f53d743b61244a7500787e72aae56586796c1e"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
