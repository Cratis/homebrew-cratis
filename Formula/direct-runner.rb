class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.4/direct-runner-3.167.4-osx-arm64.tar.gz"
      sha256 "5adfa7489a254309d6c2c72f7350c1e0864c9524ed1a3a737cd03dd4bde5821f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.4/direct-runner-3.167.4-osx-x64.tar.gz"
      sha256 "040adfabac85b14d3a9287c2b3477cb4a1a3596c3a4641e7753ae8905a5e3fd6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.4/direct-runner-3.167.4-linux-arm64.tar.gz"
      sha256 "724cb5bea7b4c3b43f748f7dbd17fb1e4ef90a3a664fab5596270ffb937ecf6c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.4/direct-runner-3.167.4-linux-x64.tar.gz"
      sha256 "75e59c3071937eea682a9b5daae811c1360fa4bba6763dc839935c7926a7300e"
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
