class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.10"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.10/direct-runner-3.184.10-osx-arm64.tar.gz"
      sha256 "8ce325984a21e6f967ac291eb9338fefb5d489a86977b4423b96327a27095476"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.10/direct-runner-3.184.10-osx-x64.tar.gz"
      sha256 "18eb797748f21c8681cdc0745769895951af82ae8b830d3193b2c4cfbeda5add"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.10/direct-runner-3.184.10-linux-arm64.tar.gz"
      sha256 "87ac9f6a748f20b0f6bf59430e3f3560482a1725c3727cdbdb99a2a72d5f4c05"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.10/direct-runner-3.184.10-linux-x64.tar.gz"
      sha256 "c5b9f52dfb064e859f8c8c3e6d3b68d0454b1fbe331b9a175b1bf7d83b5c3f10"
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
