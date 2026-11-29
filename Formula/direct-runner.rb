class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.155.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.2/direct-runner-3.155.2-osx-arm64.tar.gz"
      sha256 "c5698925b6807d95ff384708288ee6c99cf841a5cc917d0674977df6aee24825"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.2/direct-runner-3.155.2-osx-x64.tar.gz"
      sha256 "d52a99e59426bc85407404d5e4e7bb40cc4a89d89d6e44949ebc6ae855aa3094"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.2/direct-runner-3.155.2-linux-arm64.tar.gz"
      sha256 "af7ffce420f6b1c054ca8efc02a08b1a67344e5801f8ca391f9cde25ebbadf0d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.2/direct-runner-3.155.2-linux-x64.tar.gz"
      sha256 "50760556820abf048c033601e63d03e84d5f8d56c2778cd1ceae1cac88c99567"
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
