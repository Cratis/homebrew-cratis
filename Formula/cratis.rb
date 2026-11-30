class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.160.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.160.0/cratis-3.160.0-osx-arm64.tar.gz"
      sha256 "a5542108c127c33ed981a2ff2dc7cea72dfa4a31255739125537cc514fe503ee"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.160.0/cratis-3.160.0-osx-x64.tar.gz"
      sha256 "e289ccbae9235051860d9ae0d50f7463c4f15e343ac2608f827334bd17d47587"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.160.0/cratis-3.160.0-linux-arm64.tar.gz"
      sha256 "09383534449a9eb4d232836922ef3e4f5125e1b906e33a7a794d382a111e9b50"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.160.0/cratis-3.160.0-linux-x64.tar.gz"
      sha256 "3cd7027a9245c42b6fef501c54b8a79fe77f0ad0c25ed261d09f52d291bd5c40"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
