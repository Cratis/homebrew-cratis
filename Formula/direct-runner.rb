class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.198.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.198.0/direct-runner-3.198.0-osx-arm64.tar.gz"
      sha256 "c6c01424c35ea4e71ac5641fbc221e463919e6ac1e0b4ec252686d8bbf32d843"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.198.0/direct-runner-3.198.0-osx-x64.tar.gz"
      sha256 "93d887064b5cec844d73e9f997c8b8c2df4f80119befbae150d5dad81f18babd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.198.0/direct-runner-3.198.0-linux-arm64.tar.gz"
      sha256 "e62bfe2f52dcd29ea155eb7e04a94481095a9d874b1941d496dc119f15796e6c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.198.0/direct-runner-3.198.0-linux-x64.tar.gz"
      sha256 "6e2465b6d2a685199331c60ef2cbe71fe39b14ab737b7a962ca1d2d22d7a3172"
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
