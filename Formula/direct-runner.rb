class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.4/direct-runner-3.185.4-osx-arm64.tar.gz"
      sha256 "e2521cb48f8911c72192c57db391d283d1ecb321f8aa8de7496f8e041fbb4141"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.4/direct-runner-3.185.4-osx-x64.tar.gz"
      sha256 "e03de84bd9bef26dbcf5885fc2c63e85db5504d4d8df669c2f9b67a121317f03"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.4/direct-runner-3.185.4-linux-arm64.tar.gz"
      sha256 "d86feccf3edf531f4897dd55867fa7fae2c85e908dc3c6928ae665105c71c128"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.4/direct-runner-3.185.4-linux-x64.tar.gz"
      sha256 "d4310db718d83ce4e5526c4777525764ad70ad7ea042fa012555f83ce44ec0f0"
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
