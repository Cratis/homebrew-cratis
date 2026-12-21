class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.250.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.0/direct-runner-3.250.0-osx-arm64.tar.gz"
      sha256 "caeceafd6e1fb1e609eb58c6597d8178642ff757928e8c097bd30f6b4c03d66c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.0/direct-runner-3.250.0-osx-x64.tar.gz"
      sha256 "10a3279112cdfbcce7ee37a6f1e73700c7c14da42e5d224b43d6746e91fb08af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.0/direct-runner-3.250.0-linux-arm64.tar.gz"
      sha256 "55772ede16842bdf061e9d62da4f2d6f6c398233e97c161258cbaa124b1c1951"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.250.0/direct-runner-3.250.0-linux-x64.tar.gz"
      sha256 "b09ea9b247ea4dc203ad36461fd01be960cfe6f5a6fb2c3160c595ed6d3fdab4"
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
