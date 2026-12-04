class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.169.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.169.0/direct-runner-3.169.0-osx-arm64.tar.gz"
      sha256 "cac922f8b60ffceead18719b3a0f59684ef2e06fb2674ca78b7377f9df8e5759"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.169.0/direct-runner-3.169.0-osx-x64.tar.gz"
      sha256 "13684af0558fe510d581b0657231a0d1db66f14b978205cc78a2e51947909785"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.169.0/direct-runner-3.169.0-linux-arm64.tar.gz"
      sha256 "d5eff2c814034662f92edd553b0bcd769262c6c7963e9ca2548ab8f955bb149d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.169.0/direct-runner-3.169.0-linux-x64.tar.gz"
      sha256 "83baf879929815dceeaa6ff28cf129e28f77ce0cb41bce56652e353c45486e35"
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
