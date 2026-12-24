class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.193.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.0/cratis-3.193.0-osx-arm64.tar.gz"
      sha256 "052d8cc23c53d41098fcd70c226ae6fb4bcf142ff62d5272521fe60454f932d8"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.0/cratis-3.193.0-osx-x64.tar.gz"
      sha256 "553341a0abf928095d1e08ec144975ad5b8518e687d548ab67c0c64904891987"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.0/cratis-3.193.0-linux-arm64.tar.gz"
      sha256 "9da00b590414da033e3aa65f59fa3c8c54b22f1c069e168a9a9616bebf639126"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.0/cratis-3.193.0-linux-x64.tar.gz"
      sha256 "4ed0742ab197535c429434fca6e299e22da51bf310b27245d6776f759758ac29"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
