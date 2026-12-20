class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.7/direct-runner-3.243.7-osx-arm64.tar.gz"
      sha256 "d2e4631c96e684404cc26e10d0a2c87d2b669b962f99b86d0f1cac9a39a32008"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.7/direct-runner-3.243.7-osx-x64.tar.gz"
      sha256 "00b374e5d91d022660c7ac6c33ef5de27d0927024ce500d153ab669031ed734d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.7/direct-runner-3.243.7-linux-arm64.tar.gz"
      sha256 "73e7c951c563d6f38d62dab00c15ce93653a5946cf8ee659f9d11ecfa7a19800"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.7/direct-runner-3.243.7-linux-x64.tar.gz"
      sha256 "4e847f4a311939139130400fe605af21d170ab1212a3e6759c1c1e8bba9d1c38"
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
