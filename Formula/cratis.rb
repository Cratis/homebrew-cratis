class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.172.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.172.0/cratis-3.172.0-osx-arm64.tar.gz"
      sha256 "09aae56940deb1d13b46fd0ede38d9230c8d0f5875dfd2e1c22fc0325df6a34a"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.172.0/cratis-3.172.0-osx-x64.tar.gz"
      sha256 "8a111edc1b1b7a5d7e65c4e0519df4a39ca582bc3e2f6ff286f727294090b4c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.172.0/cratis-3.172.0-linux-arm64.tar.gz"
      sha256 "7d324bcae74f2f0093ad3f9ac6024a410fae20c813bfceddc512f82c4b924821"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.172.0/cratis-3.172.0-linux-x64.tar.gz"
      sha256 "3ebfcb067f5c086fefe6e02a640d186537e5011cac9dfe5dc1465047ffa8110e"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
