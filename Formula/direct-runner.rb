class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.174.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.0/direct-runner-3.174.0-osx-arm64.tar.gz"
      sha256 "be3c4c66cc50c568cc5115cd5a22de6051e616809a878322c231526e8322c2a2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.0/direct-runner-3.174.0-osx-x64.tar.gz"
      sha256 "41abf5d88c5cf3c58145a878ba4c56e62093f63388e4ec014a767942ce397213"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.0/direct-runner-3.174.0-linux-arm64.tar.gz"
      sha256 "73769bec82f327f6eba761c054acc3ee3e5a422e5447d6b7333bec6de23d0797"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.0/direct-runner-3.174.0-linux-x64.tar.gz"
      sha256 "a505b23ed1760f529ef94fb8217e7427d9831cf3a7c62a565c4a855c56f9e370"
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
