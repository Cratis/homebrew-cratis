class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.209.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.0/direct-runner-3.209.0-osx-arm64.tar.gz"
      sha256 "0c3cb0a42a22bde2c370b40c82d0a29319e5607b5089a77bd94f56dff22d5f52"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.0/direct-runner-3.209.0-osx-x64.tar.gz"
      sha256 "24859b37a3047c20f576e523b538dbfe3c1e04d7071df75460acd1c36a43094c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.0/direct-runner-3.209.0-linux-arm64.tar.gz"
      sha256 "fb81f19279ff15ad66b363aa3128a339491a538e3268e5336fe14196ea1ab1b2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.209.0/direct-runner-3.209.0-linux-x64.tar.gz"
      sha256 "4baed05a97ef3ee35a98ef10ac269f77e1aa7d4ff23f708ffba5e788a04fc18e"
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
