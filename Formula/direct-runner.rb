class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.0/direct-runner-3.185.0-osx-arm64.tar.gz"
      sha256 "339649e8672ad726e5a4b2b43178d2c69aa7d2f777c11007a21652d6cf54eb05"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.0/direct-runner-3.185.0-osx-x64.tar.gz"
      sha256 "6bdb7c3bf142096ab95d0059228833553c1e62e8ad3218bac772841e98209068"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.0/direct-runner-3.185.0-linux-arm64.tar.gz"
      sha256 "5e014c83a5c200f1af8946dfde75a1044fa6ff6b6085792e9a3d64633c45d39a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.0/direct-runner-3.185.0-linux-x64.tar.gz"
      sha256 "2c468b0aaf4f25663a93f14c6c6ddc1b2ccc523d94b85d323ee73a146fa9c464"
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
