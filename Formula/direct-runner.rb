class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.8"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.8/direct-runner-3.184.8-osx-arm64.tar.gz"
      sha256 "f512ccac845e0bd63741dc103194f109a8e7979ec1d0e8977b44f69e62dc3c6c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.8/direct-runner-3.184.8-osx-x64.tar.gz"
      sha256 "901d80327efa44339d2fc9afd3c2e596ad55aa6debb8b8b8e3e2ea1f7c105372"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.8/direct-runner-3.184.8-linux-arm64.tar.gz"
      sha256 "0cd2bf93f302d1318667ef65b929960e0f380040c3b243b9744e74553bf8edee"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.8/direct-runner-3.184.8-linux-x64.tar.gz"
      sha256 "96a2100ae01de8a7a7165b7703727149376fab39f6c3549fc2457310190a27dd"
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
