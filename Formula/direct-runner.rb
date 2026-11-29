class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.154.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.3/direct-runner-3.154.3-osx-arm64.tar.gz"
      sha256 "7ae1693016235f2c874ef0db5473fad7c368966cf4809f977dcc35998141dbea"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.3/direct-runner-3.154.3-osx-x64.tar.gz"
      sha256 "204ddceccb25c0c5bd0c41d37af3b93b67cad6629c00507ea8b886d37dc88b5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.3/direct-runner-3.154.3-linux-arm64.tar.gz"
      sha256 "f9d770890f2cfca5b155fbe5db540fe91b582b5323e5373a8e1a584d8e915fd3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.3/direct-runner-3.154.3-linux-x64.tar.gz"
      sha256 "bf896795aa2d2f63a149d08004cfed1ff3667433860fc017de3661eab483f170"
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
