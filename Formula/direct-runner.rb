class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.230.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.1/direct-runner-3.230.1-osx-arm64.tar.gz"
      sha256 "7d9bdb29736ddfb354a3fdca345a690ab7a756a48dadee922caacc1c2a936f2f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.1/direct-runner-3.230.1-osx-x64.tar.gz"
      sha256 "be2c033b45efcdc95f60204a76d56ca090212f59c749cd9e8ba3c8db872c7130"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.1/direct-runner-3.230.1-linux-arm64.tar.gz"
      sha256 "ef77256c6c18b00cdc9ff4c7c13e6c2832e6475b448caa20d5aee8e62e09d4ad"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.1/direct-runner-3.230.1-linux-x64.tar.gz"
      sha256 "5c8d0dfc959c1f8e8675ee320466a3b002d5c2def2abc6cd9a696d6abdf0850e"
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
