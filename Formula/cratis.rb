class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.167.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.0/cratis-3.167.0-osx-arm64.tar.gz"
      sha256 "0f7460a222290357bb3e6ad3e0fd94bb9c475165d47a823b0dfd39b8a840a6e7"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.0/cratis-3.167.0-osx-x64.tar.gz"
      sha256 "bc288398f82ff7478657faa4fd1a252285639caf2a10b4c52ea9ffba45ae8978"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.0/cratis-3.167.0-linux-arm64.tar.gz"
      sha256 "a743c457283e5dcfbcc3c8107dac81c12fe1a355695dc6bfb2c5ea97727d8b66"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.0/cratis-3.167.0-linux-x64.tar.gz"
      sha256 "ada5bcfe06784b7ae53ece02a20f56c0cc0b0a1fe122b5671076c084c23a9e45"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
