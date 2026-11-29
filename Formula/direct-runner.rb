class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.156.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.0/direct-runner-3.156.0-osx-arm64.tar.gz"
      sha256 "c76c0ceb0ae1ceaa1c08c204343838d5bdb91f962d2ac118d88efdca7641365f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.0/direct-runner-3.156.0-osx-x64.tar.gz"
      sha256 "aa7f46410ba1e0cfe1284cdd0cda310521f02a1f1f29c8714174abc6357fe80b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.0/direct-runner-3.156.0-linux-arm64.tar.gz"
      sha256 "409fd6ae25ed8d339fa4f0cb6856034b72d5b254c0d8ee51a81c939ea639d921"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.0/direct-runner-3.156.0-linux-x64.tar.gz"
      sha256 "7c6c67ad05ac4645a67e4cb64a293dc3d934a8655aca0b939312795fc980839c"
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
