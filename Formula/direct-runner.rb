class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.168.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.0/direct-runner-3.168.0-osx-arm64.tar.gz"
      sha256 "0fa83033a67d3712089aeddaf3a0a5ddb41730353cbab0af0283713e0fd39640"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.0/direct-runner-3.168.0-osx-x64.tar.gz"
      sha256 "ff9ac62c72dc68693158903b02f43e7cd09b4010864fad77f74f2abe10a4b63a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.0/direct-runner-3.168.0-linux-arm64.tar.gz"
      sha256 "52987f5e1bdbcd53344005e2154c8644e9b23e6539f7260f803d0c41fde54171"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.0/direct-runner-3.168.0-linux-x64.tar.gz"
      sha256 "aca7e2161b8121da3b610d1881fa7937abb7d2526138755b9032697a25174be4"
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
