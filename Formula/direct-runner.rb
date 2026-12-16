class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.234.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.0/direct-runner-3.234.0-osx-arm64.tar.gz"
      sha256 "a4ec07f6981cf02c56a45699e3e3930e1d1541b1c0ec2bccc1d4ac872a9467a0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.0/direct-runner-3.234.0-osx-x64.tar.gz"
      sha256 "4a67f5891fd26ee395d07019a61cd6068674f5e0c139c7545147bb898f621d93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.0/direct-runner-3.234.0-linux-arm64.tar.gz"
      sha256 "9de5e62920d5248fa99967451c04f8fecfaeff7323da2cc98e5cb946c65af250"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.0/direct-runner-3.234.0-linux-x64.tar.gz"
      sha256 "862401fbb3cc21a3d091da1bf2e0f3b85eb70888733396d44b5b4fdb71433e46"
    end
  end

  def install
    bin.install "direct-runner"
  end

  service do
    run [opt_bin/"direct-runner"]
    keep_alive true
    log_path var/"log/direct-runner.log"
    error_log_path var/"log/direct-runner.log"
  end
end
