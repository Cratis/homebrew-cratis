class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.248.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.5/direct-runner-3.248.5-osx-arm64.tar.gz"
      sha256 "45238be18c69f7e963c79fe2ff442b75b1429ac54e27ffe88f25b37aea638f7a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.5/direct-runner-3.248.5-osx-x64.tar.gz"
      sha256 "96fa27aa39544c1e2a101b93fb1d9991ea15edff67760bf1341b7341da2aac2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.5/direct-runner-3.248.5-linux-arm64.tar.gz"
      sha256 "1b245cb58d1445c6dea96c8aaa39c0eaeff045226eb07d398469436180a5a035"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.5/direct-runner-3.248.5-linux-x64.tar.gz"
      sha256 "446d004be505d0b70cdd1a4ba9c21c129a67dcbe3819dee1424a7baf2e22c239"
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
