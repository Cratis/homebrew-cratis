class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.230.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.2/direct-runner-3.230.2-osx-arm64.tar.gz"
      sha256 "e3b1e10967c84ff228a769f52dc913af3157dfc191bf5251dbc85b168e5bfacb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.2/direct-runner-3.230.2-osx-x64.tar.gz"
      sha256 "ef0256ba4c5d1de9485d872c704d0c18ad7cc174aa032d0ca0c903073e48995f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.2/direct-runner-3.230.2-linux-arm64.tar.gz"
      sha256 "ea0da96eb06ae64eea58d403084405ac32b1cf934e50f529a788a104de47bd19"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.2/direct-runner-3.230.2-linux-x64.tar.gz"
      sha256 "69ef000a1f74216cf62d76353ac74a43f7b65cb9f21f96f132813714844cbd14"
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
