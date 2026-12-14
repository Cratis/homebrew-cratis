class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.211.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.3/direct-runner-3.211.3-osx-arm64.tar.gz"
      sha256 "a0d17886c9fed0f58fa182bb2e3ac76a7961c75dca1e726b49a9d0d15d94c92f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.3/direct-runner-3.211.3-osx-x64.tar.gz"
      sha256 "f87dea3904f71d9a6211eac7973b3f00d609bfa2a85208681d0945fb6a3ed104"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.3/direct-runner-3.211.3-linux-arm64.tar.gz"
      sha256 "437053caadb1a6b0c4ff7cbb6c26a1f2f40cea39c5b2dfd94c740dcc254d027d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.3/direct-runner-3.211.3-linux-x64.tar.gz"
      sha256 "decdd1a70e25ab1af7a31550f46927dc42806f46cc04b868c663ee503f8b8ff8"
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
