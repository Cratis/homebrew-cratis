class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.292.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.1/direct-runner-3.292.1-osx-arm64.tar.gz"
      sha256 "014ed0e0f2e9c8125f2caf5d25a21d907a766efcc57259e13976ff95ae0b71a4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.1/direct-runner-3.292.1-osx-x64.tar.gz"
      sha256 "8d32d1061ad7b539c9b55cfe8956b263724d3cf50d0cc7d29d1f55b108f11427"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.1/direct-runner-3.292.1-linux-arm64.tar.gz"
      sha256 "95c4cafff2c677107b8615ca2007d4194b9cd2d33308840ddabc4ca61297d3ed"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.1/direct-runner-3.292.1-linux-x64.tar.gz"
      sha256 "8c7abf6c22205467ee6031c90be0876582ad1dafecfbeebf5bbc87ec2c7bfa51"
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
