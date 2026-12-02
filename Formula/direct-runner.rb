class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.1/direct-runner-3.167.1-osx-arm64.tar.gz"
      sha256 "0ef2d4c5b9351845c8cdbf315a58720b5b4ee12a2c469a6e05c148571cb050ad"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.1/direct-runner-3.167.1-osx-x64.tar.gz"
      sha256 "6a0be0fc0aaf9d712647b238d0c37bf784bc43d422a066e95b0b8283efa6b429"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.1/direct-runner-3.167.1-linux-arm64.tar.gz"
      sha256 "15b2b4c677424587afeb54c64a43b06e96ccee2bddeb247168e3baa5eff91baa"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.1/direct-runner-3.167.1-linux-x64.tar.gz"
      sha256 "c36f1d3709f3366167ce4fa7b5b97ec2280a2cc010536b2ee4b7cf1568191107"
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
