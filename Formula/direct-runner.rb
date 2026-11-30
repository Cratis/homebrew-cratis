class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.158.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.0/direct-runner-3.158.0-osx-arm64.tar.gz"
      sha256 "86315c69779baa0d41ecfacba3499e1473b053cb8b9413555ce4db2e9cd64f57"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.0/direct-runner-3.158.0-osx-x64.tar.gz"
      sha256 "7e5fd28b57908a2f2c719c51290c93e25c87584c9361107f1f5a5a9015bd34af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.0/direct-runner-3.158.0-linux-arm64.tar.gz"
      sha256 "213d6e57b35e523b5a23b4835ad3c5128853b16333ff28ce21c435002beb847d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.0/direct-runner-3.158.0-linux-x64.tar.gz"
      sha256 "1c8f5bcea204552b6c5b6c8fe5f4b8352c579ed34294f4c5188a57edb6924d8f"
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
