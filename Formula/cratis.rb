class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.15"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.15/cratis-3.165.15-osx-arm64.tar.gz"
      sha256 "f933dd87f1eeb32529e754bc0541efebbf7ebaec1c5c8847def5ba8f28902da1"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.15/cratis-3.165.15-osx-x64.tar.gz"
      sha256 "fdfcda4a93ed8cc7ef3b3278fb477b99166de31a36920a09830d9e7b2fb8b76f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.15/cratis-3.165.15-linux-arm64.tar.gz"
      sha256 "6fc1091a90ba97eef60460b18ef43d4cdd2f62c422f671f43195e6717b216ca5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.15/cratis-3.165.15-linux-x64.tar.gz"
      sha256 "b22db0fef175ec2e7b7b5c820dd98821e6e10e2eefc137f6ce077e379effb42e"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
