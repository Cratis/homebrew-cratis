class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.229.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.2/direct-runner-3.229.2-osx-arm64.tar.gz"
      sha256 "8b4ba0ddfa14e4cc18d2d0ac9813ab25da492284adb99410f49592f4a0a48f18"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.2/direct-runner-3.229.2-osx-x64.tar.gz"
      sha256 "1be33324161abf8925eebccb85734eb756e8b08b2caf588de5d5e856286cf0a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.2/direct-runner-3.229.2-linux-arm64.tar.gz"
      sha256 "94d12b98044d994634b78a54818124de08147fd6e67a997ec976c995853b430b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.229.2/direct-runner-3.229.2-linux-x64.tar.gz"
      sha256 "8846ce6bf13719831613732ee5782d45f6dd4f75bfd789202982af66450df0fd"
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
