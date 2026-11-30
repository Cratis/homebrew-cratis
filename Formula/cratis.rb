class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.0/cratis-3.165.0-osx-arm64.tar.gz"
      sha256 "51a87710e0ca30597d1da26db04842e35eea2add00b590c060ff8d435ea4a365"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.0/cratis-3.165.0-osx-x64.tar.gz"
      sha256 "e10bfa356512a81da2c683a1e3589c7fa151d90cd5212f98cc7ffb99b881bf11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.0/cratis-3.165.0-linux-arm64.tar.gz"
      sha256 "4fcae33ea4b1d4cbe4b6eb024e27ef7a10f1d40779b6d803436fa7b04dc7c2da"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.0/cratis-3.165.0-linux-x64.tar.gz"
      sha256 "1ed328ed28e00aa62a8e62cdc84bf0043919f1fd31cb2d4281410fe6b5f2b9f9"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
