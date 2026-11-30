class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.160.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.2/direct-runner-3.160.2-osx-arm64.tar.gz"
      sha256 "aeaa59017aebf63c72a600d48f2e47d39a29d4ec162799b1b9796b28fc8c1030"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.2/direct-runner-3.160.2-osx-x64.tar.gz"
      sha256 "19ebee1da81f94c4e0fbca4f578d169ce35624175f85a7deca00d14f0bb14f08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.2/direct-runner-3.160.2-linux-arm64.tar.gz"
      sha256 "6dd36e5acdcf7187980f43ac98cf24d9061e0f663b611451374a9c1f91b1b0de"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.2/direct-runner-3.160.2-linux-x64.tar.gz"
      sha256 "86a71cb6708ca71354ef9af9eea41d5a2a1ad0b0a4770dae14b61821a6a6673e"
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
