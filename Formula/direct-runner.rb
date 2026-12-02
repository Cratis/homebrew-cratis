class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.164.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.2/direct-runner-3.164.2-osx-arm64.tar.gz"
      sha256 "1b0ff8249c5d315bb4132ea964a804e3ddb6e9d5bd087447beb1473dbc129d13"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.2/direct-runner-3.164.2-osx-x64.tar.gz"
      sha256 "941c449bb74faad26bed8a6e81f56a149f3328c9d570e65f5ea8d9cfc509d1b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.2/direct-runner-3.164.2-linux-arm64.tar.gz"
      sha256 "a0b202bb562c54667ea1c45d0b59876a09784e00126aea716c72f8b0fa436fd3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.2/direct-runner-3.164.2-linux-x64.tar.gz"
      sha256 "7d0e5b02d49badc8cdb4a5e345e9e68634b39da2d99024e3a4e0358cec49d64c"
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
