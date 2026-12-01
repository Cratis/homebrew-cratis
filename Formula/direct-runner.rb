class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.162.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.0/direct-runner-3.162.0-osx-arm64.tar.gz"
      sha256 "55c1a29a0fbe1a69939818ace69fa27ecee49901c79ad391f0e39f6c7758b4de"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.0/direct-runner-3.162.0-osx-x64.tar.gz"
      sha256 "2bcef3b619122adf9c21d76456d3513bdef7c94a6d222caba4f31c27f832824e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.0/direct-runner-3.162.0-linux-arm64.tar.gz"
      sha256 "d0dd16f29ad2610160de1e2c7f0d399d7640e577a392373375810b76f5981300"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.0/direct-runner-3.162.0-linux-x64.tar.gz"
      sha256 "004379d0255f21ee3145f252cf9fcd60e12ad4c37b091f6d3f82d07b6dbe96d7"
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
