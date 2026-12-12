class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.192.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.2/direct-runner-3.192.2-osx-arm64.tar.gz"
      sha256 "3b449880eedd1833a8e6a6dcd4af9d29456ca9128918ecd605e06bf61e463423"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.2/direct-runner-3.192.2-osx-x64.tar.gz"
      sha256 "2c284945ffa65970cbea472e04eb42a3d4de25fb7f6f782825383a371a70f444"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.2/direct-runner-3.192.2-linux-arm64.tar.gz"
      sha256 "0e155794bfe6b98d86fca8ad41b45a6935693fd4e027a96fcc1e709c30e86221"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.2/direct-runner-3.192.2-linux-x64.tar.gz"
      sha256 "138ea360b0b40473b5d2531200f02a083943d63384ed845194d98bde5b74b6ad"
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
