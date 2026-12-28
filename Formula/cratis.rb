class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.194.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.194.0/cratis-3.194.0-osx-arm64.tar.gz"
      sha256 "597b636a16fbbf8243163e5560013c6b37f84e9541754f09c1a75e49b52f6645"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.194.0/cratis-3.194.0-osx-x64.tar.gz"
      sha256 "7f400464b12adb0a263f1e3400d161220074869fe2c1c578d2312dfc64b2da4e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.194.0/cratis-3.194.0-linux-arm64.tar.gz"
      sha256 "901382a715b22d9b807a300abded82c8b9497a15b30ae3184cf6b36af8ed135c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.194.0/cratis-3.194.0-linux-x64.tar.gz"
      sha256 "b5f122c17f5a11bdfc625be3fc99f55f7cdd53eb1d36f9f699aea40f7719c8f2"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
