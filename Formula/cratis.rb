class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.170.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.170.0/cratis-3.170.0-osx-arm64.tar.gz"
      sha256 "a9784a35d8b19dd1e87d78452b18cb3c158e11242c41e65e4dcdd31b4520db79"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.170.0/cratis-3.170.0-osx-x64.tar.gz"
      sha256 "51f47a295e033c0f0c4a7cf1ccc2cf41cf524c9f2cef1db8321669ad6d0b67f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.170.0/cratis-3.170.0-linux-arm64.tar.gz"
      sha256 "2366ec13db9c560e9044747990a3cedbcfb763f5f19452060ad4835ff8c2d1ed"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.170.0/cratis-3.170.0-linux-x64.tar.gz"
      sha256 "dd73e75b7896ee5e1629797fe2fb94ec82fe3fb01a824067ea0b782fe94081b0"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
