class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.13"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.13/direct-runner-3.184.13-osx-arm64.tar.gz"
      sha256 "2ffd62cf3118c3e0bdce99a847a3c0e18aef10179435382e0a039a4b1ceb9509"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.13/direct-runner-3.184.13-osx-x64.tar.gz"
      sha256 "7296d585d87e227abcfe70410f895b9819bbe6a770f13550562bdedc27265eab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.13/direct-runner-3.184.13-linux-arm64.tar.gz"
      sha256 "0764b668d9c79ed09ce068f0c98e15bbd0e2832d4bf7aed8696d39832d048cda"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.13/direct-runner-3.184.13-linux-x64.tar.gz"
      sha256 "c6cb3ad1630739ff108edbce6716174a79241e0e56b95c26dee4f71d9939db26"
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
