class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.7/direct-runner-3.167.7-osx-arm64.tar.gz"
      sha256 "6d3110248b5beeaccf37be454ab9ebd392e481f5ef78679ca87a698ea1a85bc6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.7/direct-runner-3.167.7-osx-x64.tar.gz"
      sha256 "04e2a0b78ee6a41a5b4713e7505e14212938ea976b69006da61c78a300b2b248"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.7/direct-runner-3.167.7-linux-arm64.tar.gz"
      sha256 "4d28e5f76ed8cf128397962f228cef8c0b7ae44036854bc0f8a8e684d3488638"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.7/direct-runner-3.167.7-linux-x64.tar.gz"
      sha256 "d88b019f43176fd139bce434f20180a8c8a9bdf087017b9ef21ca7eccd544721"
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
