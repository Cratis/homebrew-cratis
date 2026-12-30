class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.292.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.5/direct-runner-3.292.5-osx-arm64.tar.gz"
      sha256 "0435f4309168329253651253b10d6471466d0ddf2b775bea8511f35b920e1eb7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.5/direct-runner-3.292.5-osx-x64.tar.gz"
      sha256 "83e3be4a45fd5e32e1fcb5b5e81f885692674376f765f6e668ff74330f717725"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.5/direct-runner-3.292.5-linux-arm64.tar.gz"
      sha256 "d8ab435a24519b0d7e2a8375a7aa08956f6a452c1859a9c70b041d922b92fa1c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.5/direct-runner-3.292.5-linux-x64.tar.gz"
      sha256 "0ff3b1aef08e30f85e76419d65a307fc1a99ed63731276af84d0bd1034699bf6"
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
