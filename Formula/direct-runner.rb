class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.285.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.2/direct-runner-3.285.2-osx-arm64.tar.gz"
      sha256 "c9d6713c72e232a77b894d698236de1ac937798dfe01318fcf56419ed8074d09"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.2/direct-runner-3.285.2-osx-x64.tar.gz"
      sha256 "b151de6f886779f1691cd5a5792c230d454353cd63482790653f95fae34457cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.2/direct-runner-3.285.2-linux-arm64.tar.gz"
      sha256 "ddc76db84f3954dc2a851f5172cd5e568dd27b27a313c79810e91bcdfaccd4a7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.2/direct-runner-3.285.2-linux-x64.tar.gz"
      sha256 "ffc64374ef930b2f070969f03d8994b4c3f391b2fc87feaad78b5da474e3fa6b"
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
