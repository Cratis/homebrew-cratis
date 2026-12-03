class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.9"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.9/direct-runner-3.167.9-osx-arm64.tar.gz"
      sha256 "017a5131fbff24bb756ddbc82b318f11c2f800386d02d3117cd0131a2c2a4c9b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.9/direct-runner-3.167.9-osx-x64.tar.gz"
      sha256 "550a91300cbb40bb9ddeddaf2ff0d98dd505f2400a7559909683e4aefab963ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.9/direct-runner-3.167.9-linux-arm64.tar.gz"
      sha256 "652b6f0a1fdd678f24cdc9e6591f191249aea30dde55209ccaafa1a884cb1ab7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.9/direct-runner-3.167.9-linux-x64.tar.gz"
      sha256 "69544a9d60b4a16c9dee9c826c27d5f9bbe295870e57842d5d3dc8d66469b7bd"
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
