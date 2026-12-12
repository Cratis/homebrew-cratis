class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.192.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.4/direct-runner-3.192.4-osx-arm64.tar.gz"
      sha256 "c36a6ac0552e2f1eacd22481b801ea703754cdbfd751fae38f1c6ba3b1dfeda5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.4/direct-runner-3.192.4-osx-x64.tar.gz"
      sha256 "420d562c9dfb46c5a5b3cbb03a2b84e39307713fa5181ceb7e49eca4d610a27e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.4/direct-runner-3.192.4-linux-arm64.tar.gz"
      sha256 "24c2f6ae955383f701e4984fd63507af2efde9edd8640273509fec45065a9ea5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.4/direct-runner-3.192.4-linux-x64.tar.gz"
      sha256 "3ca27173bf4599058e8895470fecd653616dda654035d9118fb1fcb9d2d3e06f"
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
