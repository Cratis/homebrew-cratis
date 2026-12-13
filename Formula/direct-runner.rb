class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.204.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.1/direct-runner-3.204.1-osx-arm64.tar.gz"
      sha256 "532d6b5a0b8d11ffca9f2d81531b397f0db588142f8ab05dcdb46e2b9424ea83"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.1/direct-runner-3.204.1-osx-x64.tar.gz"
      sha256 "9daefda26930320c00c238ff2063f861fe559fa38deafcfc9bb7ed69ee5d4613"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.1/direct-runner-3.204.1-linux-arm64.tar.gz"
      sha256 "45ad08a335266a022dda50a984671741b98200391b6552f9b4dfddb57a96ffb5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.1/direct-runner-3.204.1-linux-x64.tar.gz"
      sha256 "15e20e384e768bb914eb1fa72c681e427190a1b8e02b7ecc07587166fcb8f712"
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
