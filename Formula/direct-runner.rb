class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.302.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.1/direct-runner-3.302.1-osx-arm64.tar.gz"
      sha256 "7ca6cf407e70483ec30f9b0846212d6f6ba8bf526abe0328645397252ff6539d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.1/direct-runner-3.302.1-osx-x64.tar.gz"
      sha256 "f09a66755ed2d80654c0e22d9d97df4cd21bfd097b7f4b8eeb8230e79f03c331"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.1/direct-runner-3.302.1-linux-arm64.tar.gz"
      sha256 "97af5e22bf0e449dccd287139c355e2225adc66631798b446126ccaa2a5ead47"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.1/direct-runner-3.302.1-linux-x64.tar.gz"
      sha256 "0fa28e7e2101651d656ed9bc4fdd62ec73a3e2963ad45b60779cb6453c7f8351"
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
