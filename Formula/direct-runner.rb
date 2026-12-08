class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.11"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.11/direct-runner-3.184.11-osx-arm64.tar.gz"
      sha256 "9c1b7597a8c90ff6800bdc766f8cac9cbb95f2ef99a1506d1d416d4369ee1bf3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.11/direct-runner-3.184.11-osx-x64.tar.gz"
      sha256 "595fbf3c20781398acd63092f4a3e5c495e206e0cc646a243182d345f62f1500"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.11/direct-runner-3.184.11-linux-arm64.tar.gz"
      sha256 "841f941db22cf6548545f6aee1b685bcf28d58718110cbb1854a68440786db07"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.11/direct-runner-3.184.11-linux-x64.tar.gz"
      sha256 "c63d2a2bc38b0702814158e5d91df503ec96e3f4e970cc3580cd1b32b603d85c"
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
