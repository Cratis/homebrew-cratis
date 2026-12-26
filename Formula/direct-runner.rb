class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.272.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.1/direct-runner-3.272.1-osx-arm64.tar.gz"
      sha256 "ff51a4c5930164524effbf59689b97eb965fbf585a0638bd5b85444d1139bec8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.1/direct-runner-3.272.1-osx-x64.tar.gz"
      sha256 "7bcb182d8640fddaf118ed46e1d181309121f8e7960300741cbf24a0d193f242"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.1/direct-runner-3.272.1-linux-arm64.tar.gz"
      sha256 "8d1b77feb9d0d3014d2f270ab1127187e1a7398e8b127e2649a72b82f9b28046"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.1/direct-runner-3.272.1-linux-x64.tar.gz"
      sha256 "f33ffa332a07d3eae8c5fb99b1cb61bbaf70e1fe93f239b721789e354cda81e3"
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
