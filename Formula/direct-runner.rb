class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.161.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.1/direct-runner-3.161.1-osx-arm64.tar.gz"
      sha256 "1a26a4d63ec9d8f99668a7e247d451be9668e2386f19c6961a0aacb64d37ceb9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.1/direct-runner-3.161.1-osx-x64.tar.gz"
      sha256 "43c99e9e5e18111fab8e9f3d3781fa46d224761a79de094e27c759cdc650f8da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.1/direct-runner-3.161.1-linux-arm64.tar.gz"
      sha256 "f378a3243401bebf92eede6e33b4eab65647a97ade2a72ad2719f9163e0d64c6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.1/direct-runner-3.161.1-linux-x64.tar.gz"
      sha256 "399629fcb4ec3c492ed9ff485de851b4b882b45caacda0698fe0d1cddff02e6d"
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
