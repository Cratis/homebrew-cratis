class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.167.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.4/cratis-3.167.4-osx-arm64.tar.gz"
      sha256 "360847f431a0294d4ed2f28deb4d69d93ff2fb192e8b855d2e7da125c2cd6e15"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.4/cratis-3.167.4-osx-x64.tar.gz"
      sha256 "2e88972a548f001791de7a2a2ce485f8625ed24714a39fc21f3bdc76d2ecb3f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.4/cratis-3.167.4-linux-arm64.tar.gz"
      sha256 "26738c62048764ef802ccd44046511ea4a5da05b7173f895ba051c457543f012"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.4/cratis-3.167.4-linux-x64.tar.gz"
      sha256 "6dbccf9fdb56d60e01359de1cf36a181007dabecdd80c29b60043a7bf93a39d2"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
