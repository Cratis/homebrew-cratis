class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.311.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.0/direct-runner-3.311.0-osx-arm64.tar.gz"
      sha256 "60550e3dea122aa2f89bcc55c714ea620d578719284fbfb964c11b16b50053ee"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.0/direct-runner-3.311.0-osx-x64.tar.gz"
      sha256 "1b687810fcd330d91d503b1a3750554fb25ff9ba742fdc456dcdd4aaccd94f27"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.0/direct-runner-3.311.0-linux-arm64.tar.gz"
      sha256 "2719b7044ec8b0ab6e251c468f53bd8d2086b7d701ef738be18686f9d9599852"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.311.0/direct-runner-3.311.0-linux-x64.tar.gz"
      sha256 "a93b23008adc787c664ab823d457054b8d2af6a4a19f89ab4c8e4a7d95fc35d0"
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
