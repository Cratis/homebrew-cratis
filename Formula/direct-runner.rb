class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.3/direct-runner-3.242.3-osx-arm64.tar.gz"
      sha256 "3f9e1c9dcee296d9b252fb71f0879a2603203be7de42b20d0c7597b508f130a4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.3/direct-runner-3.242.3-osx-x64.tar.gz"
      sha256 "3c4ec2287585736c4b097f82b3ba1c76e71b475527d9a314126894bd17bdbee1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.3/direct-runner-3.242.3-linux-arm64.tar.gz"
      sha256 "9e3e0db10baa07a1bd7e9deaae543fefbbdcad73b2e5f9c718b24fbd7e47de32"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.3/direct-runner-3.242.3-linux-x64.tar.gz"
      sha256 "eea0c87453c1a1a5284fa3705a579a8c143e86cef2c7d30cde571ccad57375f0"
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
