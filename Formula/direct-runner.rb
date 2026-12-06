class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.181.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.0/direct-runner-3.181.0-osx-arm64.tar.gz"
      sha256 "5370668811702697e251f6b5569bb622973a2869464cc78376896b59af621b99"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.0/direct-runner-3.181.0-osx-x64.tar.gz"
      sha256 "2f82833cf8f119083d32890784900e96b1aab3c51fc6bce0731267e2416f80cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.0/direct-runner-3.181.0-linux-arm64.tar.gz"
      sha256 "3aec21e68e2062cdbb339b41357a8a9eefa3205a03c340342a24a82d9ac69af7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.0/direct-runner-3.181.0-linux-x64.tar.gz"
      sha256 "9730896a65957405c62f88574a6ad351cd5cb3724964dcd357761e76eebe74a7"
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
