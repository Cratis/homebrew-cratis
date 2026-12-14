class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.215.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.215.0/direct-runner-3.215.0-osx-arm64.tar.gz"
      sha256 "f55ebafb1257802a896a94ff65f5fcb16ddb5cbddcc4bc0571c5385c09e2264b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.215.0/direct-runner-3.215.0-osx-x64.tar.gz"
      sha256 "b6fd1d382f5128249eef438cddaaa73fd0f1bd78ce2cb9c5d3651fd396f6cb17"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.215.0/direct-runner-3.215.0-linux-arm64.tar.gz"
      sha256 "1604da4a0098d262c89199a0a54465b13dfedf15c1403fb8cc72e9110174ecd0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.215.0/direct-runner-3.215.0-linux-x64.tar.gz"
      sha256 "b8eef40a325458cf3bc53f8ec58912b67939fc31187be99e84492b759841ec8e"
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
