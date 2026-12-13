class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.205.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.2/direct-runner-3.205.2-osx-arm64.tar.gz"
      sha256 "efb6b6333f77c862344e2315d559857df5351158360fbe89fd6297d735c85ce7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.2/direct-runner-3.205.2-osx-x64.tar.gz"
      sha256 "5bd2c320f6d62c2282001e2d2a7e2709389995ed995207828ed8bac8de22bf4b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.2/direct-runner-3.205.2-linux-arm64.tar.gz"
      sha256 "9168bbeb0f31e89cf0ce6f8a4a5a2c426e24e35d1a95326b3f814617252c84f6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.2/direct-runner-3.205.2-linux-x64.tar.gz"
      sha256 "33bf1b68866616c164c5c64a471e02e182033d079cd8373817f86e7e93ecb570"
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
