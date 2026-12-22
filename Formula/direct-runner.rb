class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.251.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.0/direct-runner-3.251.0-osx-arm64.tar.gz"
      sha256 "9e0f67986854b757ec2741557ac9c86dee50d1be858174714d414d55e24fb766"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.0/direct-runner-3.251.0-osx-x64.tar.gz"
      sha256 "4da373e35ba9d0340aa9b44cf4e73d13c427edfa5bc793771c28aa47e63ab550"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.0/direct-runner-3.251.0-linux-arm64.tar.gz"
      sha256 "15d87aba5c87fa7c7e590d3019ebf6ba0ad43e35d2a2fcaff66de4958593bbe3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.0/direct-runner-3.251.0-linux-x64.tar.gz"
      sha256 "16184851771e68c97be00489b911dd8efd2fb1f36842db178dde765009822935"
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
