class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.265.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.0/direct-runner-3.265.0-osx-arm64.tar.gz"
      sha256 "548a6eb3f3acf196776ccc75df609d1b43a221cefb9aa5b7fa040b0aab3adb2c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.0/direct-runner-3.265.0-osx-x64.tar.gz"
      sha256 "4563072df89e3624cbedfab5935793227ccad6fff923028b06723391a37e8a48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.0/direct-runner-3.265.0-linux-arm64.tar.gz"
      sha256 "5843eaa34af70a9453f7f843e8c05971aac5d7c132a56ead6dacc10bf23aaebb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.0/direct-runner-3.265.0-linux-x64.tar.gz"
      sha256 "72e6cf27ceebb75fb338544996dbabcce467e2ee3e8e1030302b6425a199796d"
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
