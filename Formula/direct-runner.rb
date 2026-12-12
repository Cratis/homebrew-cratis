class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.192.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.1/direct-runner-3.192.1-osx-arm64.tar.gz"
      sha256 "36409a0bb82b7f75dd645846e1b9c9100830a8a8b3e78b8dda77a037b9bad0c9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.1/direct-runner-3.192.1-osx-x64.tar.gz"
      sha256 "302d87012fc6c5d9ead216f4e4438a8e4ae35fa58e8b372cf9b147702cac5190"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.1/direct-runner-3.192.1-linux-arm64.tar.gz"
      sha256 "b0ae04f994b70761d46650fdd411f4ae36226cd8176375568a3e374f189a9be9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.1/direct-runner-3.192.1-linux-x64.tar.gz"
      sha256 "892bac9f91a90a9d39f242c95fa63525cf6d8b352906c168039cbccfd5b01216"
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
