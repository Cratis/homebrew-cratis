class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.23"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.23/cratis-3.165.23-osx-arm64.tar.gz"
      sha256 "151ecc2416b985b0aaaf83e309637f37014385808cf73aab624eaa756aa23aa6"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.23/cratis-3.165.23-osx-x64.tar.gz"
      sha256 "88834b2c4b4a23d510b11c888dd4129bd171aefe814ae36e607b98fdfc5715d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.23/cratis-3.165.23-linux-arm64.tar.gz"
      sha256 "6355513f6b0a566ef0a69bc08c85df2c8546abf96167cff85b5aa785db61f9a3"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.23/cratis-3.165.23-linux-x64.tar.gz"
      sha256 "f9125a0e1a233ae2578b0bcc0ebd32363e7fdc81da0106f7f711a6b3e93c9a5e"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
