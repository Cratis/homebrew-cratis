class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.167.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.5/cratis-3.167.5-osx-arm64.tar.gz"
      sha256 "819c48708a58dc9c0222e5a76848ed38bc475b8f77ab003d467b00cc9568fcc3"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.5/cratis-3.167.5-osx-x64.tar.gz"
      sha256 "960217962c6c489591518612b208e9a8a8a24893bd52be8057791d7d9e545856"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.5/cratis-3.167.5-linux-arm64.tar.gz"
      sha256 "38a669bfa01c0fa99c2b485d5d9938b1939591e43353782be6ae3c89f59c3057"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.5/cratis-3.167.5-linux-x64.tar.gz"
      sha256 "23cc5a6273624386fbd047926e8ff4eec88401e479417da069d83bb123232dcf"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
