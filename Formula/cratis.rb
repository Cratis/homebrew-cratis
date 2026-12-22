class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.188.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.188.0/cratis-3.188.0-osx-arm64.tar.gz"
      sha256 "642ad1cf1b7c3ad43e816e5fe366658fab36b6ae754274b4fc5f960549372a37"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.188.0/cratis-3.188.0-osx-x64.tar.gz"
      sha256 "2517ccc63e9540c637af3e9b5a8c02d79d8ade9c859b9381a4c18c1c260483e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.188.0/cratis-3.188.0-linux-arm64.tar.gz"
      sha256 "bd49d7269effdbd65d7c492a24f88c57356c0d7d647ddbddcc6a1337e3145734"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.188.0/cratis-3.188.0-linux-x64.tar.gz"
      sha256 "34cf3783fba88d40b2bc74b677f5732461ca386627ae9bd0ce5dde88e3b9e431"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
