class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.275.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.3/direct-runner-3.275.3-osx-arm64.tar.gz"
      sha256 "41d84f78c96d9334e0938f300d74af25554ec81ece2e833bb99dab232d332be3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.3/direct-runner-3.275.3-osx-x64.tar.gz"
      sha256 "5b305c80bf14b4b12dac8d31be76b49f277e8c3cc589345f42f276c56ac674ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.3/direct-runner-3.275.3-linux-arm64.tar.gz"
      sha256 "56826d6977536a9c000ac0d31fc94437e6b029121d4868ac209698fa97cf710a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.3/direct-runner-3.275.3-linux-x64.tar.gz"
      sha256 "ae03e3aa8b350e09ccd9ee5273f0c453c88a5a840170c5841339c16b1dc46b72"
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
