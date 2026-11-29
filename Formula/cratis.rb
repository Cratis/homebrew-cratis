class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.157.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.157.0/cratis-3.157.0-osx-arm64.tar.gz"
      sha256 "a288a3ac901e5c1054a8b1a9aec92d001752e474d8c876d17c4d4d345728fd1b"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.157.0/cratis-3.157.0-osx-x64.tar.gz"
      sha256 "775ba73e2d69d0f5a23e863a76f68299ebcf29cb87f7b959360cb26814bfddcd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.157.0/cratis-3.157.0-linux-arm64.tar.gz"
      sha256 "f4e6a9355d0362c195306fef136c4431fe914789d97f555c57e28da5d225f632"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.157.0/cratis-3.157.0-linux-x64.tar.gz"
      sha256 "2826ebdbccd56e30e2e1387c4a0c8a781accf9cb1a2c0716df08aa3a04a978ee"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
