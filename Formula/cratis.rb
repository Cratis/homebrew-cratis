class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.195.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.195.0/cratis-3.195.0-osx-arm64.tar.gz"
      sha256 "4262ed98e24487d898c76dd01e55b190b3aa157c65b8a95e90f35ac63c96610a"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.195.0/cratis-3.195.0-osx-x64.tar.gz"
      sha256 "0fc520dee9cbf1745bd2bf9869593125e20442179b2a05ba69f740a68901c66e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.195.0/cratis-3.195.0-linux-arm64.tar.gz"
      sha256 "149ef5026b3e7e8c4d1e402c0bd34191954e7c76b64fbe61bab19dd1c5f2ac49"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.195.0/cratis-3.195.0-linux-x64.tar.gz"
      sha256 "770b489dc953582c24a29231b62a6f6abb9ce0c2c46b87caabfff58e0e9622e5"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
