class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.179.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.5/cratis-3.179.5-osx-arm64.tar.gz"
      sha256 "36062fd9a27450cf3df87b0bc049e6c802578a21b91d64b062c014a27437e68e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.5/cratis-3.179.5-osx-x64.tar.gz"
      sha256 "8df32605539299fb51d6ca169514f201a028328611c641376e088d70d6e73957"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.5/cratis-3.179.5-linux-arm64.tar.gz"
      sha256 "bbae0b80c4dadd251b82e17a3fd41c8d71a1212d23fbfa2995abb76dc0959412"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.5/cratis-3.179.5-linux-x64.tar.gz"
      sha256 "06ad98e4a3d9778d9a55e858cd6bbb2bfda67a178c5f226ba0f63a1775dd12ec"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
