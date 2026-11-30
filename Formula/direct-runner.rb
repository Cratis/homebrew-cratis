class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.161.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.0/direct-runner-3.161.0-osx-arm64.tar.gz"
      sha256 "1bb73b886eacb7a1fdaf781f989966a5631c7e04b1d636f8d33753ff32c2a079"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.0/direct-runner-3.161.0-osx-x64.tar.gz"
      sha256 "1a36ba3e39d791a2171228e3b6d42853c13dddf7a07b9be19785989924f1844c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.0/direct-runner-3.161.0-linux-arm64.tar.gz"
      sha256 "34eba20a86601f02c101a389915f339c7b19d53023a4073135cd055bee61c3cb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.0/direct-runner-3.161.0-linux-x64.tar.gz"
      sha256 "012d47e5a4e34d8bc1c991fb50f0c9155792baeabc2bffd214969a5ebe369706"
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
