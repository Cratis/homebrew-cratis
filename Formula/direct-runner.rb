class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.223.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.4/direct-runner-3.223.4-osx-arm64.tar.gz"
      sha256 "b0f9a6a16563c9859ce2c20f617b3ee6e23a64626fa81b7a5c2be97cfb250956"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.4/direct-runner-3.223.4-osx-x64.tar.gz"
      sha256 "e04741377ac0ae415c47fd96938eaf6dfa16d4c5575a3c49901467cab901398b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.4/direct-runner-3.223.4-linux-arm64.tar.gz"
      sha256 "ee1b527ebe4dde873da5abccac8c115fb0c6e298dcbfb6726590e66811cc7cea"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.4/direct-runner-3.223.4-linux-x64.tar.gz"
      sha256 "9501a55a4832b3363fda55511c14e24d3716a20c0485f5d60de2905a5d30e16e"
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
