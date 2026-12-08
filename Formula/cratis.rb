class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.177.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.177.1/cratis-3.177.1-osx-arm64.tar.gz"
      sha256 "8f5ecbb89392723d1403bda0e5bb1575985d98e3d1957b8a39f1fabd610bb03d"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.177.1/cratis-3.177.1-osx-x64.tar.gz"
      sha256 "fc963493122ee10043bf630b119b75eafb79325e9770427f57834ca65df16ac1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.177.1/cratis-3.177.1-linux-arm64.tar.gz"
      sha256 "e29acdbfafcc515036cf4fa743cfb695775fb654053531d7699f3313ccf81498"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.177.1/cratis-3.177.1-linux-x64.tar.gz"
      sha256 "6c9bb47580848922b668828b33a3dd4eab17bbf9534ca669a1f50ae8daed02d6"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
