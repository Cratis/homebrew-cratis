class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.159.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.0/direct-runner-3.159.0-osx-arm64.tar.gz"
      sha256 "62a03c9046df9b753abb813db38654851bead775d2a37f3bc9c2d88e2edc5380"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.0/direct-runner-3.159.0-osx-x64.tar.gz"
      sha256 "f5a6d76115c2269647c2d6ab067af92c690eca31aeb8940d1bac47755ef8e6f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.0/direct-runner-3.159.0-linux-arm64.tar.gz"
      sha256 "a8f6c36030815b7208c471360e98ab1ba2aa627dba5157c2215356942d993429"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.0/direct-runner-3.159.0-linux-x64.tar.gz"
      sha256 "4b20a5f3f28aa0f7c0d477c878c38dc2c1b278d40438d317bd0a4c533303a00d"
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
