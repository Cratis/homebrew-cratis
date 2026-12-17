class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.239.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.2/direct-runner-3.239.2-osx-arm64.tar.gz"
      sha256 "a95f63891a1c42e3d65149a24692105ce14a11cd19ec14b41aa0a0def8190abe"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.2/direct-runner-3.239.2-osx-x64.tar.gz"
      sha256 "0ae4e4ff2f7c0ec52c8c9185a1c2aab8e4468f18d5dea0b2fed4eaeb000571e4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.2/direct-runner-3.239.2-linux-arm64.tar.gz"
      sha256 "fe7bf2225fc869fdc7b8469a63d97e62057149dc7e04bed0ce0b3b29b1e7ea8c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.2/direct-runner-3.239.2-linux-x64.tar.gz"
      sha256 "bba8894b1ec75b5e455159a66913710ebcb88a91dac8e25e382cd8154ce57fe1"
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
