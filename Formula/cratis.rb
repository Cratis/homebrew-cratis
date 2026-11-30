class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.164.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.164.0/cratis-3.164.0-osx-arm64.tar.gz"
      sha256 "3ed75f607ddab133d34d679b6f1d0d757a426ccf0410ce437b27ad2da73c14e3"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.164.0/cratis-3.164.0-osx-x64.tar.gz"
      sha256 "27a720c84adadcda467fbf98e29f00f27914dbf48610903dde34ee72522ec600"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.164.0/cratis-3.164.0-linux-arm64.tar.gz"
      sha256 "3bfcb342b75fccf15a8c9103dae1f9ecd9e09a450ef5da87fc3e78179b5b907b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.164.0/cratis-3.164.0-linux-x64.tar.gz"
      sha256 "b81b3c761f06dd87e1da67a09ba88bb6c6753319cc3011b6c1a182079d96ceec"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
