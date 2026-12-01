class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.163.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.3/direct-runner-3.163.3-osx-arm64.tar.gz"
      sha256 "8faacef8eec4fa591c68d5e3d6ee230ee7b7472f42021c8bb82e04ce133ea046"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.3/direct-runner-3.163.3-osx-x64.tar.gz"
      sha256 "2357d28160069c88b0251d0595f41492ffabc7b7e0e20d0838847b767c3fa0a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.3/direct-runner-3.163.3-linux-arm64.tar.gz"
      sha256 "7954d365214f28ef4fdec8f63ecc5b39994206b9c69bb7737e1100e2144a6b5a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.3/direct-runner-3.163.3-linux-x64.tar.gz"
      sha256 "0d4c3c09bd503a190ccdca23afd654ee60fb588a949e7af0a5d087b3d75d4256"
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
