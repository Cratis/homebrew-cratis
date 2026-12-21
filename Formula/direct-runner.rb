class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.246.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.246.0/direct-runner-3.246.0-osx-arm64.tar.gz"
      sha256 "7ef988abf71eabfb544f2e8ed9487f57aafb5ce2bfcdef8e86f7ed52eed8c54f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.246.0/direct-runner-3.246.0-osx-x64.tar.gz"
      sha256 "096794b8b66041a6bb394da4966738b258508f17466b51fef42d5fa8e35c82f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.246.0/direct-runner-3.246.0-linux-arm64.tar.gz"
      sha256 "b8ed1cf2314e21affad864b5553defe0c44b5f1bebfbcbe28812b367b7ffc19c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.246.0/direct-runner-3.246.0-linux-x64.tar.gz"
      sha256 "9e1b7e895ee227a6c648a0f3f5e8df86beebf91a28f94ad137efaa4de11f4fdb"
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
