class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.1/direct-runner-3.243.1-osx-arm64.tar.gz"
      sha256 "6f30eeb08137f5767399d4c7c756f3999e5db4885fa795845c2257d280784f99"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.1/direct-runner-3.243.1-osx-x64.tar.gz"
      sha256 "95fb95c1013c05369a39206620188018815d6f59ad09ad219d6ccca7bdd67b35"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.1/direct-runner-3.243.1-linux-arm64.tar.gz"
      sha256 "63b252fc3c10063cea9b734bcd18dfc57e82690fc84264e61e6ba3c7abb97c66"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.1/direct-runner-3.243.1-linux-x64.tar.gz"
      sha256 "c1936a089e12ec5f55897fa490c217dc1a0ad2703c9501261d281d7a863bf226"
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
