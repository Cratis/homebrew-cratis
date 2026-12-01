class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.18"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.18/cratis-3.165.18-osx-arm64.tar.gz"
      sha256 "8072f317249b88c4215719cbb7bcb97fa28610a6359c19f3953e9f1dedce06dd"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.18/cratis-3.165.18-osx-x64.tar.gz"
      sha256 "753f65499ac9290652f22adad1c81300a50a7cd163d37c880cc62f1c519b1f9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.18/cratis-3.165.18-linux-arm64.tar.gz"
      sha256 "583eec4c56c6b68ecd64d7179e095584852ea05ce2de55e166e8d8f154e7175e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.18/cratis-3.165.18-linux-x64.tar.gz"
      sha256 "cc41ad08f0f7e1e9f5b293391bd0c60f0b53a6d90eba4ac656841987f7b0971b"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
