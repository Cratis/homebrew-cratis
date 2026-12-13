class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.203.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.203.1/direct-runner-3.203.1-osx-arm64.tar.gz"
      sha256 "ebd81b7b32ad7be127aab4d55e8b609a2c499bb54d41dd7ad29bc660f16d71ee"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.203.1/direct-runner-3.203.1-osx-x64.tar.gz"
      sha256 "191ce795415db9a0310e6cbc42aca7f3c0a5c17560ba00a67c2241400346d0b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.203.1/direct-runner-3.203.1-linux-arm64.tar.gz"
      sha256 "00bdead422432d636915cc4fabe5053b71e0bf0d11ee75e19cd540f33a42ac8d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.203.1/direct-runner-3.203.1-linux-x64.tar.gz"
      sha256 "1f060d70753d21eac299c23e974a74e9bf60fbdddf1b35b7fac4193e22b631a3"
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
