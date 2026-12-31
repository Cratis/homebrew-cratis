class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.295.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.1/direct-runner-3.295.1-osx-arm64.tar.gz"
      sha256 "592371e075074302abc4f60f96e0a7d9d0b2e6d70dc882a85cb018dd00408d8b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.1/direct-runner-3.295.1-osx-x64.tar.gz"
      sha256 "f568316a1ad44724e35694261e06ba5bc8ae24e606c345db017902209fe59a56"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.1/direct-runner-3.295.1-linux-arm64.tar.gz"
      sha256 "4174e88ec1eee182f28dd7a1feac32f1077c27db2ef4011f6616a268e20b4593"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.1/direct-runner-3.295.1-linux-x64.tar.gz"
      sha256 "1a912c8e68fb9b55461be996be49eb8111cd465d0c2db5964f6c08eb036b7d2c"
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
