class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.254.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.2/direct-runner-3.254.2-osx-arm64.tar.gz"
      sha256 "c66e4a62f950548ba047aaa92d2c64eaddfeb37ba92de7e5d23f37701c3e7820"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.2/direct-runner-3.254.2-osx-x64.tar.gz"
      sha256 "81c6b805ae1aaa91e32cf5550901ad5e691665af8e8cb90dd4ee3a51cacfbdd1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.2/direct-runner-3.254.2-linux-arm64.tar.gz"
      sha256 "430a4224c51cc52926953199606e134f2dc8fc8a67138c66bca3626cd171adc2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.254.2/direct-runner-3.254.2-linux-x64.tar.gz"
      sha256 "f40838172418be1affbbb539d145e4998758a3b7e9dde5f3fabe55833ccc2f3f"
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
