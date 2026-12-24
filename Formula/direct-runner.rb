class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.261.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.0/direct-runner-3.261.0-osx-arm64.tar.gz"
      sha256 "92dde5a8788d4a2323a4b81d6669a9c8597aa0a1f2af8b411432de8fef85653f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.0/direct-runner-3.261.0-osx-x64.tar.gz"
      sha256 "ccb47ca2265dab3bb50cd211aca0e155003269e50158c5bb4c8f85cd1cfb1814"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.0/direct-runner-3.261.0-linux-arm64.tar.gz"
      sha256 "22b666955bc27a5635d6b4cb8f6901c0ef73e5bcca44f1381066ca152f6c072f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.261.0/direct-runner-3.261.0-linux-x64.tar.gz"
      sha256 "8cacbc67d3d44fb849cf16f66cdbd62bcafc3145b3ad5b7e0550e2d8d83ddc25"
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
