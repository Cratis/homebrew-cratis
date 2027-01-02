class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.311.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.2/direct-runner-3.311.2-osx-arm64.tar.gz"
      sha256 "ed5bb2836fe581fd56e5e44138c0d8a39de0c5f39ef43a67e86f09a8ffe972bc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.2/direct-runner-3.311.2-osx-x64.tar.gz"
      sha256 "f948847c9b136cc1a77920c58484e9475552760e0557a09adb2d2241225755bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.2/direct-runner-3.311.2-linux-arm64.tar.gz"
      sha256 "4a39a0645d21945c717898139ab9ca0486d7e811787699881dc4cea20c0279ca"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.2/direct-runner-3.311.2-linux-x64.tar.gz"
      sha256 "ea8c5636825346ba406af543f2c80e17545b3e2b7ba175181b3e4352d64550fb"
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
