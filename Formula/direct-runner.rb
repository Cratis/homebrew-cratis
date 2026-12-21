class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.248.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.4/direct-runner-3.248.4-osx-arm64.tar.gz"
      sha256 "030e14001f977765525aa4f0087f55ef7abca8ca851fa96351458fef8ea222be"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.4/direct-runner-3.248.4-osx-x64.tar.gz"
      sha256 "1dadd538bac94fd6c315a2a0ed530543408b157d08514f7c8a03a681d2fc6c08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.4/direct-runner-3.248.4-linux-arm64.tar.gz"
      sha256 "bff6aa7f1117190ea694a735601799c491ab60d243c83028bb051ecec884f6ac"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.4/direct-runner-3.248.4-linux-x64.tar.gz"
      sha256 "81a7a5fd3b2e4cc900c9c4612ee189874dc79682e28a920e57e996e495477761"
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
