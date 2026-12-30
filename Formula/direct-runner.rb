class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.291.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.291.0/direct-runner-3.291.0-osx-arm64.tar.gz"
      sha256 "54a7179be00ca50ed50f50b5d2e51e37a72525f98c9d5205c916e7df914a99a2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.291.0/direct-runner-3.291.0-osx-x64.tar.gz"
      sha256 "396818d426371f5feb674ff7ab8080ec69c9a7de3a4ef0558cc8585b080460cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.291.0/direct-runner-3.291.0-linux-arm64.tar.gz"
      sha256 "ec8404cceaa4f620da184662158134d0c3a51d9f97cb0ed8019a50606e438c96"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.291.0/direct-runner-3.291.0-linux-x64.tar.gz"
      sha256 "d78693341d257e55c07125b7d025603c4f8d54cd942a6f552402343a908d078a"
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
