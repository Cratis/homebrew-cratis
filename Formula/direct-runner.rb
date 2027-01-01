class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.306.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.306.0/direct-runner-3.306.0-osx-arm64.tar.gz"
      sha256 "ec9c575e0453f6a6c7df0b215474e077498b523dd00b2caaa24412fb7f2c2b85"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.306.0/direct-runner-3.306.0-osx-x64.tar.gz"
      sha256 "f3031a4b27ae34b33ed241b4e6afca364940ee93544209c81d724e62cf39fb9c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.306.0/direct-runner-3.306.0-linux-arm64.tar.gz"
      sha256 "26c3fbc2cc8185dd5ee85f2ad2c93df2c5b410d69e8e34aa5b55cf14ab21f070"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.306.0/direct-runner-3.306.0-linux-x64.tar.gz"
      sha256 "968f2a65d8cc75a8a99ad985c1058c6e2859f5fbd30d773794df103ae6ac6af3"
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
