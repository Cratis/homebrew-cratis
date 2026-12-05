class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.175.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.175.0/direct-runner-3.175.0-osx-arm64.tar.gz"
      sha256 "f1c0e5d44b6d8582ef5e2ead2260d18389d84f4940c3e33dceb32486f10b33ed"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.175.0/direct-runner-3.175.0-osx-x64.tar.gz"
      sha256 "93fe73751c3a4edb8faa877373205340113d465dae4255437947375575795864"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.175.0/direct-runner-3.175.0-linux-arm64.tar.gz"
      sha256 "114d28f5789e8a8b4d934ddeb21aaaee5c5a8f9f2408e7579d66a1a40d16199f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.175.0/direct-runner-3.175.0-linux-x64.tar.gz"
      sha256 "d8076cdf5fb44fe7e9ff0fa6e1507532efea020d41cd2c9f41d15b2cb70f3025"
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
