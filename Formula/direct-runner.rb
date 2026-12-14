class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.214.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.214.0/direct-runner-3.214.0-osx-arm64.tar.gz"
      sha256 "2815b242814e6fe28c73c4b1ca76ec040b22306596e8184c528fa523a53f1a40"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.214.0/direct-runner-3.214.0-osx-x64.tar.gz"
      sha256 "e9d37f62a310414d80fb8f802f6a0793cfdc60ab970bbc2f66b98471c9b8da27"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.214.0/direct-runner-3.214.0-linux-arm64.tar.gz"
      sha256 "ac830ab98b299a0ce44ed59b247298e203b15488c0305862aec93b251d20f5b1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.214.0/direct-runner-3.214.0-linux-x64.tar.gz"
      sha256 "ef7f716477d25f821c61e05da9e5a99cf8595f57f33fcd7b962d46e35171838e"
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
