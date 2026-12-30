class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.289.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.289.2/direct-runner-3.289.2-osx-arm64.tar.gz"
      sha256 "08a974f94503ec2ffd3ab2bdc15cc1b731f0aaa8106e4aa1f3a96b7f76ce6d0c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.289.2/direct-runner-3.289.2-osx-x64.tar.gz"
      sha256 "beeadac0b2305670db811ca5aab6f57e5161940bf519fc2a02c590bb630ff8a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.289.2/direct-runner-3.289.2-linux-arm64.tar.gz"
      sha256 "d393f8b831709f73b6ebe042768098a0b15b7fe4c8ec42ca9ae9fdc9bc8efd33"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.289.2/direct-runner-3.289.2-linux-x64.tar.gz"
      sha256 "f218eaef9fe745bf339dfcd59aebcedfffd0a6c86b7762c45f97383beb663211"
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
