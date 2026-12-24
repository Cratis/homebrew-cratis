class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.261.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.1/direct-runner-3.261.1-osx-arm64.tar.gz"
      sha256 "d8e7c96c972a75aa09a5b471d0e29ed2c7a655200e069610a3d0effc6ea9b993"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.1/direct-runner-3.261.1-osx-x64.tar.gz"
      sha256 "9c82c8edbd9de61319843d1080e51a84c4f6489e60718f5f4ab871abd2a45eb1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.1/direct-runner-3.261.1-linux-arm64.tar.gz"
      sha256 "a118024fc6478f0ceb4f91f17d9b367dd00251fddcbc87c6efba34366ffe8044"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.1/direct-runner-3.261.1-linux-x64.tar.gz"
      sha256 "696a787fdbd359c246ea691cf49e992dbf6d3dd93a4cc61c79d550d74032f77e"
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
