class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.223.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.1/direct-runner-3.223.1-osx-arm64.tar.gz"
      sha256 "46bb884affd36fe72df188234b0cb0b89dc2fa1cb81582354a12e387dbca16cb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.1/direct-runner-3.223.1-osx-x64.tar.gz"
      sha256 "add692aef412b77894d8ab48836cc5060866ce87de13004a0829787d71544593"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.1/direct-runner-3.223.1-linux-arm64.tar.gz"
      sha256 "e2530fa3d15d975d9b5543b3758f85a1512379a34680e1851572f92013630f15"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.1/direct-runner-3.223.1-linux-x64.tar.gz"
      sha256 "a6f4dce50ce664084dca740a66f48467ad857e20939ffb4568d0d0d380b5a2fd"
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
