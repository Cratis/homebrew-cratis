class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.174.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.2/direct-runner-3.174.2-osx-arm64.tar.gz"
      sha256 "bf730d2192c8a99729f0cf6026bc91d7aedb56b5e1b5b5f6ca8c8e9060193eab"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.2/direct-runner-3.174.2-osx-x64.tar.gz"
      sha256 "dfbfc6b2826657597378d5f0beee56ec6688c38c7b3d180a2664c2f1ed719527"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.2/direct-runner-3.174.2-linux-arm64.tar.gz"
      sha256 "884a8df180328c88d34ea5398fcaed1d3d26bfa15927d4bf0f626faf7b0abdd4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.2/direct-runner-3.174.2-linux-x64.tar.gz"
      sha256 "76b87fa365feb1a909affe5d644d2a8a693728aa83f7b0fcc2b065681d726540"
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
