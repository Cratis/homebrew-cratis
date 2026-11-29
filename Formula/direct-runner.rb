class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.154.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.4/direct-runner-3.154.4-osx-arm64.tar.gz"
      sha256 "1fcf7ed4e7ad5472b43e35855e48635dbbd3fb9ca4e265a053b4d07279c40331"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.4/direct-runner-3.154.4-osx-x64.tar.gz"
      sha256 "63fe827d12f06f70e7fdafda85d4ab0cbfab32fe75af8de58e253d3353fccc6c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.4/direct-runner-3.154.4-linux-arm64.tar.gz"
      sha256 "01d01a5c8e5ad106ac81231350eaeb823c59fe0cf307a6636236510bde405455"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.4/direct-runner-3.154.4-linux-x64.tar.gz"
      sha256 "8d1c63e03430cb7ed44cc1faba7799205087bc58f657adc155766d2696733668"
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
