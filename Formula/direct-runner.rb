class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.12"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.12/direct-runner-3.184.12-osx-arm64.tar.gz"
      sha256 "e5e416c719d45afd2e9ac0113d2176f743633c050c9a540496bec5bec60d77c3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.12/direct-runner-3.184.12-osx-x64.tar.gz"
      sha256 "a2a21e0abc1fa6a1b1d10cb7ad5102be67fba8f6a69019e17ea8be8959df4cf9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.12/direct-runner-3.184.12-linux-arm64.tar.gz"
      sha256 "630bf94d3e9decf46134c5178c53b069199d6be85d4a9a796b88c8bfa7a428a4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.12/direct-runner-3.184.12-linux-x64.tar.gz"
      sha256 "4c7c67ad8a3b5be67466fddef1a5780faaf3c36b0ac6914e8fa239571bcc758b"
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
