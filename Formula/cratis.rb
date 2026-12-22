class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.190.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.190.0/cratis-3.190.0-osx-arm64.tar.gz"
      sha256 "1f52ca42e7c864d1bba3b047766a3bc50cca3c1b9fb8257e5e0d6607eb20dd25"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.190.0/cratis-3.190.0-osx-x64.tar.gz"
      sha256 "55dff78be7c501cc39a1eebfc0064cfac023e7f24f27ccccc28234e7082d06ed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.190.0/cratis-3.190.0-linux-arm64.tar.gz"
      sha256 "a988501fb58d1d805929c176c2da99d32b562c5e23ceda83628ac346e6800fed"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.190.0/cratis-3.190.0-linux-x64.tar.gz"
      sha256 "97c004ad285499b66fc9a4ca1abe23eaade039bee8be3aeae34bb8e4c9d5eb23"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
