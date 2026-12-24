class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.193.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.1/cratis-3.193.1-osx-arm64.tar.gz"
      sha256 "32823ebdcf7e4764d293dad84ff211ff333e180bddabee9a8f9aa07b6448c7c8"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.1/cratis-3.193.1-osx-x64.tar.gz"
      sha256 "61adb3c7c11b8f979dc77ba7aea1d630d1ca50056a59ca7d5e5ba9fdfa1d54d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.1/cratis-3.193.1-linux-arm64.tar.gz"
      sha256 "d63db38348e56b4651199ec5c6fc12e6db603b033eec78705ca1277d09f05167"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.1/cratis-3.193.1-linux-x64.tar.gz"
      sha256 "277b31b81fec1e76fe8761dbfcf18cb4b389e30607a4ef03aba27df0187ee49a"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
