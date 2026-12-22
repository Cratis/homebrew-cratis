class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.187.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.4/cratis-3.187.4-osx-arm64.tar.gz"
      sha256 "134d04ee1d658908026e9b831d7130765cba6d08b5e9b90775ef3c074a7b74e4"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.4/cratis-3.187.4-osx-x64.tar.gz"
      sha256 "2c689ad52a232ce5096cee0c4f9f868980ce40fef4f60f654232bb7a71b6be37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.4/cratis-3.187.4-linux-arm64.tar.gz"
      sha256 "913a38710992c5420bb822a0b9dbae73ee47a48e1eea1f1f7ffb9a14eb555514"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.4/cratis-3.187.4-linux-x64.tar.gz"
      sha256 "073d95af33c94aead7b9b2293c142628ba2fbd9c07b8c1f0bc7722da5225db25"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
