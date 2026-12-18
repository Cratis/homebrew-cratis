class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.183.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.183.0/cratis-3.183.0-osx-arm64.tar.gz"
      sha256 "edc315c9c4f2a6c5f6d228d1ae4ab3c721a8680d868095ffd0682c71a225e2f5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.183.0/cratis-3.183.0-osx-x64.tar.gz"
      sha256 "b19c03be16445ea5cbbb9112af11a2ac8ac0cc4a5efecac5b6f1ba1ea7a84172"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.183.0/cratis-3.183.0-linux-arm64.tar.gz"
      sha256 "e0defa2ca1cd1d35f0c545374b47683093e0779efdda182924ab158d0ba40e98"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.183.0/cratis-3.183.0-linux-x64.tar.gz"
      sha256 "67eba387e36505882ee806bad24e1cb75cb827b7daf987e5931e3f23ba1b4770"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
