class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.167.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.2/cratis-3.167.2-osx-arm64.tar.gz"
      sha256 "2ea430659c7f223ee7495849f96c2da578de6dd5835a28d952a6f49fe54def45"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.2/cratis-3.167.2-osx-x64.tar.gz"
      sha256 "56e5c9b068d7f9f252b0438ca9f5293a610ec6fec3561cec737aa1af650e2fbe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.2/cratis-3.167.2-linux-arm64.tar.gz"
      sha256 "0b00a2545696dce1b7b94ccf59c8eb074fe68b5f848cc8e56f4a593c6145a408"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.2/cratis-3.167.2-linux-x64.tar.gz"
      sha256 "d544bc5aa618e762d78d8f60b0124a23a1029e02852e59d0c574f4456db2bc9a"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
