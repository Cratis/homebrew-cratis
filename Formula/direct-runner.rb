class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.156.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.3/direct-runner-3.156.3-osx-arm64.tar.gz"
      sha256 "ce2498f3342e260ad4d36409f67e992d1becc5ae24b360fb4d7ced84d151d5e7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.3/direct-runner-3.156.3-osx-x64.tar.gz"
      sha256 "54c2ddd487dd6f26fc4aee1a95c81dae203dc240f79f77402f57303d0f34975b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.3/direct-runner-3.156.3-linux-arm64.tar.gz"
      sha256 "c463b902aea18d62fdba9a87cabb807dce7385992da46a6063337c4308c1510f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.3/direct-runner-3.156.3-linux-x64.tar.gz"
      sha256 "21718a67a0dd7ddaa7ad0ee6b2a63edcd3a2eb8513a4a9a02d5946d45992945a"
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
