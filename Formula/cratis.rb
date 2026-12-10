class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.179.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.2/cratis-3.179.2-osx-arm64.tar.gz"
      sha256 "4e37719e61e3b0548ec83c25168830a464e756dbcf88ba2308cc6e75c37161a5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.2/cratis-3.179.2-osx-x64.tar.gz"
      sha256 "fb1a37ad8a618fdb955ed2df09834870f74328582c09efa10349f52efd75e673"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.2/cratis-3.179.2-linux-arm64.tar.gz"
      sha256 "378fec539703c1c3e1ee0b3cd1f9277e207ef0f9f13952f90014e79f32aa3b55"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.2/cratis-3.179.2-linux-x64.tar.gz"
      sha256 "8a1a19b26da37964e826c819bba4019a9b402e14d29522a62db183b0a5820795"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
