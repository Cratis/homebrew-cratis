class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.19"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.19/cratis-3.165.19-osx-arm64.tar.gz"
      sha256 "d1f72a5a39f033f6ed9182f17252faeafacb5eafb311da99decd21865aca6e76"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.19/cratis-3.165.19-osx-x64.tar.gz"
      sha256 "7df4404e6f7861d0417df8f295a96a630cbb77c6eb30e82837772d1261e2a5ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.19/cratis-3.165.19-linux-arm64.tar.gz"
      sha256 "906f9b4a8f296a37ab1d73c6f2161ae7ed9182d3a75858d14b141a3686ff3334"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.19/cratis-3.165.19-linux-x64.tar.gz"
      sha256 "10c9ce8ead5ef7162f8c3323002e0b89d5a57e2c480aaffb42bceacc04ebc3a4"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
