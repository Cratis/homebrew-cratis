class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.187.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.1/cratis-3.187.1-osx-arm64.tar.gz"
      sha256 "f9ecbe5d561a2828e7aa541db5a64971f65c86cc0e7c29696d6c7f6cd6251daa"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.1/cratis-3.187.1-osx-x64.tar.gz"
      sha256 "2cc315a661cf520727965f81ba8c2d5e05dcadabca7a342f2cbec0c64b463570"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.187.1/cratis-3.187.1-linux-arm64.tar.gz"
      sha256 "13c15c23063fded9b6b9db7ffcbd7c40a55e44cbbb57d56dedd3b3e5fc13117e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.187.1/cratis-3.187.1-linux-x64.tar.gz"
      sha256 "648a4d1ba46b673cf6ccf9f916a31c8e532ceee356f34c4e68ed0aba4a6c2cde"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
