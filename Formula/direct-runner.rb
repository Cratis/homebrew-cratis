class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.182.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.182.0/direct-runner-3.182.0-osx-arm64.tar.gz"
      sha256 "fa1e0823928266b0ef14bf9d96aef15bc82a45f64085419e762d336eae1aa5c3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.182.0/direct-runner-3.182.0-osx-x64.tar.gz"
      sha256 "835f945dc48bfcc0a8c313bdc074de77df6d229e554f3fc38fcda88a55561656"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.182.0/direct-runner-3.182.0-linux-arm64.tar.gz"
      sha256 "ce4723d7b0128fffd7728e4bc9ed0d41b3d2327f3c1219e0c9e4da18039edc5a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.182.0/direct-runner-3.182.0-linux-x64.tar.gz"
      sha256 "2d9ab88d1ca1e784986cd9ab71d37da14c88ae5b10ee4d706bcabf81446b1543"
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
