class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.3/direct-runner-3.185.3-osx-arm64.tar.gz"
      sha256 "5187370a55edd5b5e25600b90d0f4f9739ee874557c09a8ad093f11c2009a701"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.3/direct-runner-3.185.3-osx-x64.tar.gz"
      sha256 "462209b9a274a6d1aa9af49ae9e8fa95c6ed0fe5dbf854cfd5bc08df302bb92d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.3/direct-runner-3.185.3-linux-arm64.tar.gz"
      sha256 "577b4e254ea2b93a9db81fc7c8502df07ec099360b67130afb08987cbe8eccf9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.3/direct-runner-3.185.3-linux-x64.tar.gz"
      sha256 "4665285064f9ca0ab1c5179705dae269d722268c08a26a2c9b23f1cdc634bafd"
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
