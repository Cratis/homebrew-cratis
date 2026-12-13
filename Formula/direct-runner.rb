class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.208.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.208.0/direct-runner-3.208.0-osx-arm64.tar.gz"
      sha256 "db6204bf2ba9eed050e520792d595229bde00a9be30e167d9334086296accb7f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.208.0/direct-runner-3.208.0-osx-x64.tar.gz"
      sha256 "a328de1a351f93a25c38e58ace9d260ee71b37850e13bcef75088f6297cd096b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.208.0/direct-runner-3.208.0-linux-arm64.tar.gz"
      sha256 "016effc3678a93100ade4a4a34b67f4df040c3950191c17eebf84e861907d5fe"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.208.0/direct-runner-3.208.0-linux-x64.tar.gz"
      sha256 "419f6655ca52e3afb141b9243d5a9b6420bac95fed72fab8476de07e7bc6914b"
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
