class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.283.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.1/direct-runner-3.283.1-osx-arm64.tar.gz"
      sha256 "a25788017dc1c11fd968ae2922afee457c9d325141e3c75d909c936ebfaf5351"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.1/direct-runner-3.283.1-osx-x64.tar.gz"
      sha256 "4e47592b6c488431f1e5c3bd039b82efb2def1c5b4f599ff008b10cd739fa034"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.1/direct-runner-3.283.1-linux-arm64.tar.gz"
      sha256 "731102a32864a3f33cba3f24ea5e443e40077ef4edc44f7c33edd8a2b341e0fd"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.1/direct-runner-3.283.1-linux-x64.tar.gz"
      sha256 "0a98610afbd98cfcb9f27694fb9500343e93d9d9415daa4fe19c954c3fe713a9"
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
