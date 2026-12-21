class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.186.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.186.0/cratis-3.186.0-osx-arm64.tar.gz"
      sha256 "8d16b9b8cceace6b3a5639f5bb4908a9a0e97c05e41936a63494fc7615ea712c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.186.0/cratis-3.186.0-osx-x64.tar.gz"
      sha256 "e7e02f9cd3661c0036b284fb09b521ef8fae2245bbf44dea3729f5ceb9cd0abf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.186.0/cratis-3.186.0-linux-arm64.tar.gz"
      sha256 "f57304e5742cdb08724ced3521281963a017b15938d2baffdf1311920d63d717"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.186.0/cratis-3.186.0-linux-x64.tar.gz"
      sha256 "c4d5e63f812fdf95f724ecd24c2e0feb02cd76c8d12394c507cc5c290c72f7c3"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
