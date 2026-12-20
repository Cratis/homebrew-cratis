class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.2/direct-runner-3.243.2-osx-arm64.tar.gz"
      sha256 "d5c7bc9e2c546da9356bcc02a07698a392cb33859cec6c5aef5d3e0fa246c21a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.2/direct-runner-3.243.2-osx-x64.tar.gz"
      sha256 "5588c30c3d2a28c388c73a3686f8505a4a3326aa87f3d001050084e9faffec15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.2/direct-runner-3.243.2-linux-arm64.tar.gz"
      sha256 "b9551e16c6a8175ade35e8e2b9e1e57ebf328a3e70edec7e8ee70319e3c8a444"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.2/direct-runner-3.243.2-linux-x64.tar.gz"
      sha256 "79b81c606ae4d2e039a6b2e9e57e277237a559e2b2b79f3c269ded39a4e890a1"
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
