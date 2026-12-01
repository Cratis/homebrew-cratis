class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.162.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.3/direct-runner-3.162.3-osx-arm64.tar.gz"
      sha256 "eab7ffcce58c6081ad43e8709fcd64488df0661d71af63a3b99c9eabcd98bbdb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.3/direct-runner-3.162.3-osx-x64.tar.gz"
      sha256 "90c2905984673c7efbf7b264cc1648188ba44c8ebb0c161e8f8b2846724a6744"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.3/direct-runner-3.162.3-linux-arm64.tar.gz"
      sha256 "a9d6bb36f2c9403c28bf9469f30db289027550faaf8c0a86eb4fc3cc0668ea18"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.3/direct-runner-3.162.3-linux-x64.tar.gz"
      sha256 "e3b835a7f7349ba91be8c98af16b162a082f5b8b7aa63002e8d77d2bf4971741"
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
