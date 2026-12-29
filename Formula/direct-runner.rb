class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.285.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.7/direct-runner-3.285.7-osx-arm64.tar.gz"
      sha256 "e6c6c21e853aac1480c8556bb0bd3e294c3a1bfe3ba0e83da4de97f663253fbb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.7/direct-runner-3.285.7-osx-x64.tar.gz"
      sha256 "1328cdee3445e40b572cd54803cf2ab868dbbc4ac1b6c3f84b4b1bf3c20491cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.7/direct-runner-3.285.7-linux-arm64.tar.gz"
      sha256 "3ff6796ff3501d1f0c007e3cf6b0317e79b3e0ec4675d35ecbbb3f06bb0ddada"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.7/direct-runner-3.285.7-linux-x64.tar.gz"
      sha256 "821f50403360f22ba10776661591abd2fd6c8c9208ab25e0abb73a28c4b85fbb"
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
