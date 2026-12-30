class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.292.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.3/direct-runner-3.292.3-osx-arm64.tar.gz"
      sha256 "cf0f5d6fc6b56533f31109bf08239856feb76cf4c50f6fc441e9271d179b0713"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.3/direct-runner-3.292.3-osx-x64.tar.gz"
      sha256 "69b5ee95f3731730c7e74df5b01c1d9662b4252b455f164e3c55824db0e290ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.3/direct-runner-3.292.3-linux-arm64.tar.gz"
      sha256 "d18f7ed93d5ba794d65bcbcdc85699e8ecf8d644c946551ccbb06045f32ece0e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.3/direct-runner-3.292.3-linux-x64.tar.gz"
      sha256 "eeeeac5402962c40ab8578cf897cab11faae717beffbf87bb3a88b4c2a07a499"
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
