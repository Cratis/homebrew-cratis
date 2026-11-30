class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.161.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.2/direct-runner-3.161.2-osx-arm64.tar.gz"
      sha256 "0eb414362fed0c6d8ca4da9eec7238f62be90e66f391240a6cc7febc3dfc18aa"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.2/direct-runner-3.161.2-osx-x64.tar.gz"
      sha256 "0f1bca20b7e4bd18d75413109c08e37a8b72e3d69e85758adbfd6ddf869240e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.2/direct-runner-3.161.2-linux-arm64.tar.gz"
      sha256 "f47a2c461722adb0e8c8f6f305db1ab4f94989c7bf34929a6f116c53fff5d693"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.2/direct-runner-3.161.2-linux-x64.tar.gz"
      sha256 "f5f0341813498d68c2a516a9346261bc7d2549bdcc88d8b0ad80ba6c17c53dad"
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
