class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.181.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.181.0/cratis-3.181.0-osx-arm64.tar.gz"
      sha256 "1cb1f06e70bb6819b5b4b79cefedda0b11b5a1f86a7b76c07110eb3a937d5aac"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.181.0/cratis-3.181.0-osx-x64.tar.gz"
      sha256 "94fd6f162c6f179a29a3691ad603e8154cc403b0544b4455c2f517259114f846"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.181.0/cratis-3.181.0-linux-arm64.tar.gz"
      sha256 "70dc93631fa893843f4c080b4de5a23ee389c1b453bcbd1204149db5eb39430f"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.181.0/cratis-3.181.0-linux-x64.tar.gz"
      sha256 "616ff4830f3853b547fe3caf7d4ddd3427dbfd893866370cdce1e2e9f9ad0a89"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
