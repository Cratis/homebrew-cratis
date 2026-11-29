class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.158.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.158.0/cratis-3.158.0-osx-arm64.tar.gz"
      sha256 "a60f0b83944087b00139e3758f79d26045f85c9928df8688846688198df229f5"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.158.0/cratis-3.158.0-osx-x64.tar.gz"
      sha256 "147bd348b05aaec17b06fe977bc00a13f580289ef9b4ccdba1fbc4150a617972"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.158.0/cratis-3.158.0-linux-arm64.tar.gz"
      sha256 "cc96d0355dc774d2f0acb150e50e61914953a60c0bca2d57c0c2bffdd17fc093"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.158.0/cratis-3.158.0-linux-x64.tar.gz"
      sha256 "1b2be7a37e0f0e5c21d41b9c97c10a29306c50cbe4e6825f9228bcf77f80ac50"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
