class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.166.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.5/direct-runner-3.166.5-osx-arm64.tar.gz"
      sha256 "71f0f14c58e8f743914ceb717b771b286d7810fcff46e4ca0d01797ad8d7c367"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.5/direct-runner-3.166.5-osx-x64.tar.gz"
      sha256 "46ae205f2ea7a45c9e1bc892a50119e689cb97ecc9461d9bd012360b868084a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.5/direct-runner-3.166.5-linux-arm64.tar.gz"
      sha256 "63fa12ba535415aa105147a2d942d9c8e228dd5032b4844ed294353a3ff1bc56"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.5/direct-runner-3.166.5-linux-x64.tar.gz"
      sha256 "4a9c286517a44df8f28d02f5d6a98640ee82eaeb194811218d8870b0b277e8a0"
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
