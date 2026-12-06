class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.179.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.0/direct-runner-3.179.0-osx-arm64.tar.gz"
      sha256 "619ad816b6b35cd5241964316a9bfa70740d45b44c01614a49d2687ff142ef1f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.0/direct-runner-3.179.0-osx-x64.tar.gz"
      sha256 "ef68209c95efd26cc31cc398b2cded08f6a3d5bbb647cabcb2cb8d89afecba3e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.0/direct-runner-3.179.0-linux-arm64.tar.gz"
      sha256 "d8699e5019230f1ad3c7b21631df9ac9f72b70ded7f81a09038ff1486c8450a8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.0/direct-runner-3.179.0-linux-x64.tar.gz"
      sha256 "1826af775aa0594c82fc988ab1580bb606d3de0044dd7cb4ed073985784595ad"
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
