class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.209.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.1/direct-runner-3.209.1-osx-arm64.tar.gz"
      sha256 "e5d937fd25e439e5156a215c8aa6501ffe29844bdb75f60fe02e30939d285701"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.1/direct-runner-3.209.1-osx-x64.tar.gz"
      sha256 "7f4f7f6a37493cbd5385b066df32674e736efc40d176dbe68c049ca77301484b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.1/direct-runner-3.209.1-linux-arm64.tar.gz"
      sha256 "a16d4876ec823e9b5bcb3e7d40ce46b031f493c661d3db79c04cfd6e3b34ff4b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.1/direct-runner-3.209.1-linux-x64.tar.gz"
      sha256 "f4cfb2bd8680e273faea19fdf78790cca55ed38860952cf429a525bb993bc0ee"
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
