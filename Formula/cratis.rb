class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.174.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.174.0/cratis-3.174.0-osx-arm64.tar.gz"
      sha256 "2fb8889d9fa43445225ab6ab38b2ab2a6de5e2abb373145a06c9c8a8e019bf49"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.174.0/cratis-3.174.0-osx-x64.tar.gz"
      sha256 "b5aa034c1c286e07d5394dc174ade3f6ddd4c5c82bd789ce5b76202dee04a3b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.174.0/cratis-3.174.0-linux-arm64.tar.gz"
      sha256 "717347c8dd63fb05ae44039897380cd2007558506caddce51217ec8ccf58236e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.174.0/cratis-3.174.0-linux-x64.tar.gz"
      sha256 "0f1f7da7b5e7b0671b7b88153920dc86ec431ce92b91ab7073f6df69543cdbac"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
