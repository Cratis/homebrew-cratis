class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.277.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.277.0/direct-runner-3.277.0-osx-arm64.tar.gz"
      sha256 "659f9df8652a5d91b3b38a061381ab1a76880f70d9b2f28ae1f3659037943228"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.277.0/direct-runner-3.277.0-osx-x64.tar.gz"
      sha256 "eca9ec07a9899410fbe87208b84a730457d2212fb213669f4847c4ee5b27aef7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.277.0/direct-runner-3.277.0-linux-arm64.tar.gz"
      sha256 "9370ba513c5419dca87d23facf5d650c37655848955a0a12e7e9dd5c862c067d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.277.0/direct-runner-3.277.0-linux-x64.tar.gz"
      sha256 "643243bda2a6348917c5b798285ba1ea5ecdf33ba48b335b72e02567bce56d7f"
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
