class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.27"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.27/cratis-3.165.27-osx-arm64.tar.gz"
      sha256 "a6610973a2e00f2ac54bd95eebb10ce20680dd47643ef18c104e4f37792c54cf"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.27/cratis-3.165.27-osx-x64.tar.gz"
      sha256 "58349a329fa53e68c223dc207de6929f19ffea324bba509ba40d66a9c89b4f59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.27/cratis-3.165.27-linux-arm64.tar.gz"
      sha256 "c68ab96a26296e742d0f17ff8da648f5f49e26f97784a424c8d4e907f0a58d50"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.27/cratis-3.165.27-linux-x64.tar.gz"
      sha256 "a57985f503108d9acea4a5284b94b22109b3cf06ff0ca939293eb925f385a9b0"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
