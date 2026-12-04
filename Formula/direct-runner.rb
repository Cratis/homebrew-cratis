class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.173.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.1/direct-runner-3.173.1-osx-arm64.tar.gz"
      sha256 "27f7a1d49d2131993ac6e95d8cd321885438b84dc8cb67afb5c1b9fe6edbc0f6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.1/direct-runner-3.173.1-osx-x64.tar.gz"
      sha256 "ce57174abbd1d0b09e535f8123ff5226d64d58b4d8b6382fcb49dc89cde8661d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.1/direct-runner-3.173.1-linux-arm64.tar.gz"
      sha256 "a39db87fff1c85f9d8a60ab28c3b5263ed19f952810c22e5d6a312e21b20f1b4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.1/direct-runner-3.173.1-linux-x64.tar.gz"
      sha256 "9b873b2aad4b2244d8c5e988d076268fc15f1747ab5a7a1c2a530b671b4d29d2"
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
