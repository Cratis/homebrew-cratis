class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.193.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.3/cratis-3.193.3-osx-arm64.tar.gz"
      sha256 "7998956a9b935bb064e3e82ea3364fadfce4e6244525ca9291e76aa95e82aa33"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.3/cratis-3.193.3-osx-x64.tar.gz"
      sha256 "75b6f36e7ab787dc067fab7d9ea7d02838b2231c04327451b006395f8cebe90b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.193.3/cratis-3.193.3-linux-arm64.tar.gz"
      sha256 "baae391bcaaa403776f9b26fc59ef8c7bef61255db3062a3d547fb01d4f924c4"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.193.3/cratis-3.193.3-linux-x64.tar.gz"
      sha256 "6d34e67604016623695dd20ee2f5abc772db45f645905aa3addc4173094770b1"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
