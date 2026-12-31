class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.297.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.297.0/direct-runner-3.297.0-osx-arm64.tar.gz"
      sha256 "770671d0b4e248a06f818409498c9a5d99252c6a5c8454ebd000fb705b3e6e7f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.297.0/direct-runner-3.297.0-osx-x64.tar.gz"
      sha256 "20d51552f440406dd7ad7bf39e109e372b1659d1720302207a3f1c69cc880b89"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.297.0/direct-runner-3.297.0-linux-arm64.tar.gz"
      sha256 "aef10801ca11ade9ed82e215512da44f3255e0fed39cc559013a00bf8046f779"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.297.0/direct-runner-3.297.0-linux-x64.tar.gz"
      sha256 "867f13a0e837c2d1b8b5b2e2a1dc465f3193286c5cea94962e7355f3d94d7a4c"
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
