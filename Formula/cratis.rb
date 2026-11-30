class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.162.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.162.0/cratis-3.162.0-osx-arm64.tar.gz"
      sha256 "6c75c8b025e2645aae55c3f864340a349ed14f1aa30b9ec59fba489c0d48086e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.162.0/cratis-3.162.0-osx-x64.tar.gz"
      sha256 "8820b09782467ddf808eee721f5c68a94144bf2a8204d960729b927f3c3a8517"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.162.0/cratis-3.162.0-linux-arm64.tar.gz"
      sha256 "63a82c03f806efccda6007a37f6513d6006de2936efce4a62f744e2424fcf436"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.162.0/cratis-3.162.0-linux-x64.tar.gz"
      sha256 "493e07c1192925bb98ae4113d365d270c6465f02f28dafc15022f28401dbf53a"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
