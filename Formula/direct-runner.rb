class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.290.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.4/direct-runner-3.290.4-osx-arm64.tar.gz"
      sha256 "83890a2116fac727eb6211b89a3909947ada6363019c15b1a0ec58ae5c546e4d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.4/direct-runner-3.290.4-osx-x64.tar.gz"
      sha256 "7f4de2608b69904966c5379f9f5aa6988e104662c4dbabb7d880797f7b1878b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.4/direct-runner-3.290.4-linux-arm64.tar.gz"
      sha256 "18c02e44a103b19a599dcc053e15b91eff0ab24423620ab1d683b3073af35e2b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.290.4/direct-runner-3.290.4-linux-x64.tar.gz"
      sha256 "c593db28eca95f5768f4b37be1af976cb69618364286224c4cbe946f1f3ea83e"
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
