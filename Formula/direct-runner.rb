class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.210.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.210.0/direct-runner-3.210.0-osx-arm64.tar.gz"
      sha256 "869f7d9a3a6cfc6a1cf7e54d560d0dc2c551ce3a96ce5bf750d9796ed0d4b583"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.210.0/direct-runner-3.210.0-osx-x64.tar.gz"
      sha256 "d90dd3c8c85aae6cb5f5c14925ae476a5db7393a22d93622d49d572a8d37bdbe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.210.0/direct-runner-3.210.0-linux-arm64.tar.gz"
      sha256 "aa011b1be8634e2d4581e75e0ae13806d5fea54180f73bae47b32c84b21cceaf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.210.0/direct-runner-3.210.0-linux-x64.tar.gz"
      sha256 "b22f0894ccf7fe5aa297858866b59bfa1128a3a60e8bc6a480b32a3c5dc304bf"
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
