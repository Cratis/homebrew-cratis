class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.248.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.1/direct-runner-3.248.1-osx-arm64.tar.gz"
      sha256 "332d89955de62edf7965ccd60cb6febd40ed9ecdcf40b6cbc30089fa4d4547e1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.1/direct-runner-3.248.1-osx-x64.tar.gz"
      sha256 "39e90d898be8c11d1975f4c7a99d951ecbb9366739dc4c4e439750427d95d1aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.1/direct-runner-3.248.1-linux-arm64.tar.gz"
      sha256 "dd4ce032083b82e3f1271b67b7f9237e8ea0bf81855c40d1c780fed12c1c047f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.1/direct-runner-3.248.1-linux-x64.tar.gz"
      sha256 "176621a5ec9c5b9813a52577a0498f48c603fdf34b157555fb9677d0d6a61c2f"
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
