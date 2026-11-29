class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.154.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.5/direct-runner-3.154.5-osx-arm64.tar.gz"
      sha256 "9314a4821a4ac106b84d0f488d831154950af92a581e249b0ac3b24388ec4bcf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.5/direct-runner-3.154.5-osx-x64.tar.gz"
      sha256 "04b79f71ba8ff3f4c7351933e7c8f4fafbefd1cdfebfed7b8bc07f541a184930"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.5/direct-runner-3.154.5-linux-arm64.tar.gz"
      sha256 "84c5bc493a4447ac0746eec4f68540dc4a82e44767548df88f6cb0ec303c6eff"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.5/direct-runner-3.154.5-linux-x64.tar.gz"
      sha256 "33b9bf2a6e56372ca88474ed9e9039cb8ac611b49d140e225212268339de5f9a"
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
