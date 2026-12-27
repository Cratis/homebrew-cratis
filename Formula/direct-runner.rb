class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.279.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.279.1/direct-runner-3.279.1-osx-arm64.tar.gz"
      sha256 "e93d06020dffc61a1c7ebc0aa2b819409e7aa5859a1b0a68417828230254d791"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.279.1/direct-runner-3.279.1-osx-x64.tar.gz"
      sha256 "7dcec3fa97ccd54ed645cecbcec2253b22096d2c8d4ba67e343f52609f05e93c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.279.1/direct-runner-3.279.1-linux-arm64.tar.gz"
      sha256 "6d75e4a45823adc96fd4b7a45f62e546e5bb7c08449cbdf602bd7373f4dd1381"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.279.1/direct-runner-3.279.1-linux-x64.tar.gz"
      sha256 "1bd98931c1d67b93e609a06c8643ca26c673e3c8894e80f094c55eea46c6d000"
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
