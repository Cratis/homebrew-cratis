class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.9"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.9/direct-runner-3.242.9-osx-arm64.tar.gz"
      sha256 "a38243d11c53fb309c861a026219113edc7d5ccec9fa20c8a04b4a20e955ca66"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.9/direct-runner-3.242.9-osx-x64.tar.gz"
      sha256 "c70bb96ab4434319e73cc13f0b258e0905331a53aa21ecf5a9fef9b8a3013652"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.9/direct-runner-3.242.9-linux-arm64.tar.gz"
      sha256 "e47ee9be703012d4ddab3efdc162ea3fcc16bcc8f47b81f1c91aa8618680ebd2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.9/direct-runner-3.242.9-linux-x64.tar.gz"
      sha256 "152cba2bd0a5c2aea079caaae5f174a148b243a379979b3dd00f204ea0bdb962"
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
