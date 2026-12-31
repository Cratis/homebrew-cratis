class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.300.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.0/direct-runner-3.300.0-osx-arm64.tar.gz"
      sha256 "74230cc5b4b28eb6aec18c1f241e043a62992696ba78e0fc6ddfa98aa47cdffa"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.0/direct-runner-3.300.0-osx-x64.tar.gz"
      sha256 "d0d6331e18b2a51e6e5931fdafa058fa2a82fe0caa38bcd6c9c5d76f9e394d8c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.0/direct-runner-3.300.0-linux-arm64.tar.gz"
      sha256 "f224c00e7d694a22744968a869c2b967c550a83b1579250af7b545166499c6e2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.300.0/direct-runner-3.300.0-linux-x64.tar.gz"
      sha256 "c8890ecbf436ef2bda97a22ad88a5022fc5fc4074141099547d295b21185dcde"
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
