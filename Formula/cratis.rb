class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.183.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.183.1/cratis-3.183.1-osx-arm64.tar.gz"
      sha256 "97f8edb5d7b5fd520418b48b9be4aed582b74bf21ec5e33a3a6bb71101e84038"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.183.1/cratis-3.183.1-osx-x64.tar.gz"
      sha256 "9759d3ede47a3f05b7d71354762bd2b27eef5a166b93bd1e9d48626724645ea6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.183.1/cratis-3.183.1-linux-arm64.tar.gz"
      sha256 "1cd684d378745124dcd975d51c035c4857679af923607d0521aacc2f8b94595b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.183.1/cratis-3.183.1-linux-x64.tar.gz"
      sha256 "e59cc8ea5107f69969e5fa1135a07e7b5ea151e8e891321e86d7a57fad223e49"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
