class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.172.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.0/direct-runner-3.172.0-osx-arm64.tar.gz"
      sha256 "8422dc637a89e15294baf94a213bf102b841549b9154ba3c0becb69bf93c5548"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.0/direct-runner-3.172.0-osx-x64.tar.gz"
      sha256 "97cc2a251ab0528369d9d4cb14b578d38cb65d587e7d718a81216834b911b5cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.0/direct-runner-3.172.0-linux-arm64.tar.gz"
      sha256 "8fad00c8a59786612c13a9bb473242e52b163ffea83b09ef5f0e07bc894fb10f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.0/direct-runner-3.172.0-linux-x64.tar.gz"
      sha256 "b93907d8cbb88df1b64b48cafd91b5d72f84e1d7c56c8ea6f3335ee8e05cf7bc"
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
