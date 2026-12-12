class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.192.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.0/direct-runner-3.192.0-osx-arm64.tar.gz"
      sha256 "2c19f98704aa0f421dcf5913a769861e2654628cfef6689e07cde9ed6d010f9b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.0/direct-runner-3.192.0-osx-x64.tar.gz"
      sha256 "2184843f56b9981dd98794610d7a96cd3728cc241d28b4cd383daec2c7474234"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.0/direct-runner-3.192.0-linux-arm64.tar.gz"
      sha256 "2baf9005b39ea6df3650a37dbdaad442f32156406843fe0c6e5d18323da63b6a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.0/direct-runner-3.192.0-linux-x64.tar.gz"
      sha256 "b31e635d90d82f9bce8d29ef503facb1c86c5e200a446ac60afa4ae56eaa4fc3"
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
