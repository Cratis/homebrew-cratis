class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.155.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.5/direct-runner-3.155.5-osx-arm64.tar.gz"
      sha256 "f38a15698d5b5a8cce34aa76d13c7d0370195f6937a30db7e6240e6e51682aaf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.5/direct-runner-3.155.5-osx-x64.tar.gz"
      sha256 "1bf3afdc8d45dcae141d30e85aed7d2a0b98b7aefff3749a8a4aa1eb5f79da06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.5/direct-runner-3.155.5-linux-arm64.tar.gz"
      sha256 "a5ba67b9bd8fbd63f6ea5aef39665945bec9f14fccc3fd1eb6e1e25277e18bc5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.5/direct-runner-3.155.5-linux-x64.tar.gz"
      sha256 "40ab47c2cdd99c37af517ac87651d5d233f4218133036db7d1b4fcbb74c4215e"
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
