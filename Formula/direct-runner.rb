class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.205.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.3/direct-runner-3.205.3-osx-arm64.tar.gz"
      sha256 "7a3f1e371f429d22ba12e5ab71bf90a68972d72bbcbfa9846b543bd3604ed9e1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.3/direct-runner-3.205.3-osx-x64.tar.gz"
      sha256 "f60a7a4c5762167a46c100115fa61fe52774024f4294b1d05eb4d16241725c72"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.3/direct-runner-3.205.3-linux-arm64.tar.gz"
      sha256 "7b2a4f5878274c408d3b2d078f76bd1e634c34e6a932a48fa67248a49e819f1d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.3/direct-runner-3.205.3-linux-x64.tar.gz"
      sha256 "c62370de260ddca3f3a2285ae1b5235067e2d4b4c8a2a0d2183e5cb87fdfaa8c"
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
