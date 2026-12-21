class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.185.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.185.2/cratis-3.185.2-osx-arm64.tar.gz"
      sha256 "948a59e5999bf3bc129eaee4e5ca1a158abff23068aeaa743cf9dcd1d3cea89c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.185.2/cratis-3.185.2-osx-x64.tar.gz"
      sha256 "0e71a16cee9dacb72bde3c35d0a5bfaee6811197d5894467cf2d5b061db16f7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.185.2/cratis-3.185.2-linux-arm64.tar.gz"
      sha256 "c8b1313d06e26f78dcd6c25dccc37220bb5630565157dd1aeef97bc60c94c2d6"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.185.2/cratis-3.185.2-linux-x64.tar.gz"
      sha256 "3e7b48c028074bc4e378bad91a4e730a0dc5f11f98b4e42848e9e9ee5b4befd7"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
