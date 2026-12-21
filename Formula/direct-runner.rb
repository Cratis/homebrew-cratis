class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.248.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.2/direct-runner-3.248.2-osx-arm64.tar.gz"
      sha256 "e5cd16a6ff91f4f6768b0747c33e88994dc13ef484298967672bc9fa3276b6d8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.2/direct-runner-3.248.2-osx-x64.tar.gz"
      sha256 "86ca0483add0da56fa8d31bade415cfb3b32504368eafa7c1ec48d6277512857"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.2/direct-runner-3.248.2-linux-arm64.tar.gz"
      sha256 "8bccea3fb71ee14743f4d118fbaea6c15088b1dae7e60cae73c7d77ceabf3971"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.2/direct-runner-3.248.2-linux-x64.tar.gz"
      sha256 "330ac5ff2f66a382ab4056922539e120404acf5c2b4011282022b6c38bb6f47b"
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
