class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.190.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.190.1/cratis-3.190.1-osx-arm64.tar.gz"
      sha256 "12a712a4dfdd663737203b2e2460841938a82e90a1711af6547351fb719164e8"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.190.1/cratis-3.190.1-osx-x64.tar.gz"
      sha256 "bb5151a1ff48580de57b726251da4f97ccd8fbc2204bbef2cd37f2db784370f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.190.1/cratis-3.190.1-linux-arm64.tar.gz"
      sha256 "3a716aa7f23d1245423b78739050b8cc1258f48cd234b714a4abe8fb65bca79d"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.190.1/cratis-3.190.1-linux-x64.tar.gz"
      sha256 "0488b9fec12d0bf4434fbe7e0ee7779af6b71e322357e9884a10d2c036377f01"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
