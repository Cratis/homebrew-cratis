class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.265.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.2/direct-runner-3.265.2-osx-arm64.tar.gz"
      sha256 "00d1e80fa95242545658bc2bbf5bf783a7359ed9d5d0525741232add175ca25c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.2/direct-runner-3.265.2-osx-x64.tar.gz"
      sha256 "e40e2959804d5e460030e9ab749d0a17aa685bcf21c8369c712a43c0a7beb7ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.2/direct-runner-3.265.2-linux-arm64.tar.gz"
      sha256 "90db6a21f7e6b417b936fcf032ddd61ebeec74a10ae48ab3711928c22807aabe"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.2/direct-runner-3.265.2-linux-x64.tar.gz"
      sha256 "c835c5dc1611d6431652441cd23676f67ce1bf7df9391bdf3da80055a87f01f9"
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
