class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.299.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.299.0/direct-runner-3.299.0-osx-arm64.tar.gz"
      sha256 "4dc0d7f471c8b01c4509cb7253ca16fdbaf0fe68605102710c01b7337502cadf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.299.0/direct-runner-3.299.0-osx-x64.tar.gz"
      sha256 "dccca6554059c4d0c5f0eb2de50c3ee11fd23dee2e0738111c7f8b501cdfbe71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.299.0/direct-runner-3.299.0-linux-arm64.tar.gz"
      sha256 "c951531d9297605b38f7858f084d8d6bd1a622e9ecd1420e3edfac2260f07e4e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.299.0/direct-runner-3.299.0-linux-x64.tar.gz"
      sha256 "858ede4911e9b1646a4a809cfd9f64d954e9d92baa0fbe4462134cdb4848c477"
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
