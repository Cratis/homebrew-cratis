class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.166.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.4/direct-runner-3.166.4-osx-arm64.tar.gz"
      sha256 "e188da31358d39ed08055577e8e32c5a57f4552c7c35d54229e7effc37cd028d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.4/direct-runner-3.166.4-osx-x64.tar.gz"
      sha256 "55e44d69a174b6e5e36d8b292d103ca5b9fde0cb1c264619ce25d570705f6abf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.4/direct-runner-3.166.4-linux-arm64.tar.gz"
      sha256 "de02d495666ceaaa25695fb99f65450ef5c7ae10631a4f68f175fcde480e923e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.4/direct-runner-3.166.4-linux-x64.tar.gz"
      sha256 "0b53b37f891c443a4c1f6ac05b424b0ffeff2fcff77457082b58b46b268fd468"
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
