class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.257.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.0/direct-runner-3.257.0-osx-arm64.tar.gz"
      sha256 "f5a189291e57ff67c7463ac3b5b0067440782e1f1465233be28ead38993f4447"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.0/direct-runner-3.257.0-osx-x64.tar.gz"
      sha256 "a602ae72df8ebae262475472aedac28f0edaa213fb2725d8aab9ab7f4ceb6500"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.0/direct-runner-3.257.0-linux-arm64.tar.gz"
      sha256 "db27ee6c968c163e3ac484e16ad303f9ae30027f570c9bfc2d4c616767bd8276"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.257.0/direct-runner-3.257.0-linux-x64.tar.gz"
      sha256 "f5304d66897eb829bad7dc7898bf7cf90f89c633f71e3c9d75943dcb2a7022ea"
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
