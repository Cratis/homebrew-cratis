class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.263.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.0/direct-runner-3.263.0-osx-arm64.tar.gz"
      sha256 "9d289bc583d36e30edf1119fe2e3bafe0041e98de7ecec74b29d1e6a0f1b0b8d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.0/direct-runner-3.263.0-osx-x64.tar.gz"
      sha256 "aaf358d3bccf3fb8acc911c4e25ecee97a0155dc5d63924291ea1c619e85e31e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.0/direct-runner-3.263.0-linux-arm64.tar.gz"
      sha256 "845eedd5ad0af28bf456d5a6629dc98d5f7e993a053e6d631785a709e3321b71"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.0/direct-runner-3.263.0-linux-x64.tar.gz"
      sha256 "7f8369fc99dbe0236b378063ac5a2368c1a88fff686b08590d2fa01f4e8ed292"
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
