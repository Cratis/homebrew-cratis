class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.0/direct-runner-3.243.0-osx-arm64.tar.gz"
      sha256 "e079074905a21c3a7db3a91ddf6ebf7ae9fa422ad211fe7904355effac73fa81"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.0/direct-runner-3.243.0-osx-x64.tar.gz"
      sha256 "c158b4fb681fb61a19ab146344c20de21fa482d384447c0e54a96f33e6a26d81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.0/direct-runner-3.243.0-linux-arm64.tar.gz"
      sha256 "57bb833f2fd83c043b77cd85b412415daf6a62521d136ce270ab3b56ba2bb4f8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.0/direct-runner-3.243.0-linux-x64.tar.gz"
      sha256 "5b37b73fae54098c6c1aedc77b988d428468e371ad92916e376eaf1d8eab0322"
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
