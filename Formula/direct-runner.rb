class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.249.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.249.0/direct-runner-3.249.0-osx-arm64.tar.gz"
      sha256 "7312bc2861658630c849935ef86f64d22c6a7a0ac2c4e9490459cfcee5c73c66"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.249.0/direct-runner-3.249.0-osx-x64.tar.gz"
      sha256 "63e7350e37f1e7bef4a26f6e1915bd71a5131a057a26461353532f573fdbac00"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.249.0/direct-runner-3.249.0-linux-arm64.tar.gz"
      sha256 "82e5bb0cb5a862436417385ab1c6ce632313009076b4c9dcdad6bdece3d59e5b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.249.0/direct-runner-3.249.0-linux-x64.tar.gz"
      sha256 "bfc9e48815c2b6a696117570cbd2cbc1ae1c1698c51bb3eac8a791b3bf148453"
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
