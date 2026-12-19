class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.10"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.10/direct-runner-3.242.10-osx-arm64.tar.gz"
      sha256 "2e6d86466c8937fb6bc5259b6182b3a73a75a25d8e7dd91a0db35a1ead738d8e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.10/direct-runner-3.242.10-osx-x64.tar.gz"
      sha256 "985a639f1e5ce191c2f90e44e3a7646b3994c895bad6047b362491937f68279c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.10/direct-runner-3.242.10-linux-arm64.tar.gz"
      sha256 "cc9ee92b35b407d48ef602427bc88e30c607fbff6307f0f41b6035d49a7dd28a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.10/direct-runner-3.242.10-linux-x64.tar.gz"
      sha256 "052bdd9a83ff765908594088242fcf04af77abd43de816d1305353eaec352362"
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
