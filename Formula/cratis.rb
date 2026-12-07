class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.168.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.168.0/cratis-3.168.0-osx-arm64.tar.gz"
      sha256 "97adf3c5d52fbfddc34cadb110d61038b7366130d17a90bc7675aeb3e4cb228b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.168.0/cratis-3.168.0-osx-x64.tar.gz"
      sha256 "f54a520e2b4904f2030e7749ba00981fa0d211516f019b7c8241c5db400f95e4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.168.0/cratis-3.168.0-linux-arm64.tar.gz"
      sha256 "64bf83d0466207f81381c3b72f05f17606da9988980bd246b39d307a30b463c5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.168.0/cratis-3.168.0-linux-x64.tar.gz"
      sha256 "86d5b74ebfdae63018edc96ba005542b1dbe82d77f451c9003cdbfdf5d8119cb"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
