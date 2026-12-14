class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.212.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.212.0/direct-runner-3.212.0-osx-arm64.tar.gz"
      sha256 "bd9a5d439691b097632473abc420e2798ec95c59372065c9ffbdf2735af8c7e0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.212.0/direct-runner-3.212.0-osx-x64.tar.gz"
      sha256 "d3b7f6ff756810223395ffa5e1ca742a7311e38f30154d491f17e2dbc1384d4e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.212.0/direct-runner-3.212.0-linux-arm64.tar.gz"
      sha256 "07017084086eeae34d3831bb2941c431e3c79e376dd0ddf8d203f320c1871dc6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.212.0/direct-runner-3.212.0-linux-x64.tar.gz"
      sha256 "272b0cf222a7913548b019df0daa20ede08d9b79ddba8d0354a6c68e28cfb8a8"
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
