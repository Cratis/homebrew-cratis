class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.230.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.4/direct-runner-3.230.4-osx-arm64.tar.gz"
      sha256 "3252b3e36bc58d511a2a28b7c0c5d34b4a37896b7a9fb612ae90881c4b863be2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.4/direct-runner-3.230.4-osx-x64.tar.gz"
      sha256 "c36f84f77f2be7aa77d1c9b1c0ec17502759fa539d58acc6bc8904ff8d7aaf6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.4/direct-runner-3.230.4-linux-arm64.tar.gz"
      sha256 "31880d90066b9751b456ce4a80cc7998358c0356e0320011812cb5a7b0d50f3a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.4/direct-runner-3.230.4-linux-x64.tar.gz"
      sha256 "007d84961b9c58172ac400261f50052bba66fbde3486b7255a1ce083528a6c88"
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
