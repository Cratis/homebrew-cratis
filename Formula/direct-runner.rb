class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.229.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.1/direct-runner-3.229.1-osx-arm64.tar.gz"
      sha256 "e91d5d6d97d6f5de06e900949aae176f2f87db6b97566f57546d76bddc14807d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.1/direct-runner-3.229.1-osx-x64.tar.gz"
      sha256 "093c0b70bdd8000d5d2951daeaf43ec491b666aea6321265bb80cafd19f5a863"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.1/direct-runner-3.229.1-linux-arm64.tar.gz"
      sha256 "c7868d820b2777a2eb5d05df46441abad593158b0b473b3fed332aed3611b994"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.1/direct-runner-3.229.1-linux-x64.tar.gz"
      sha256 "849440e78c5d578eece6df34a0d0eb97b5abe2c09f58bfb492b7128bc894ad2c"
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
