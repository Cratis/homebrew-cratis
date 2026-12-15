class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.226.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.1/direct-runner-3.226.1-osx-arm64.tar.gz"
      sha256 "3750034da2e9fd195f0c71ec52acc704200e9e405a4188445c7f6a4048cbd6f8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.1/direct-runner-3.226.1-osx-x64.tar.gz"
      sha256 "270ad794f014a10c6a08e5bdc5e30b6885dfe963e6b60e6b70d497708457dbd4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.1/direct-runner-3.226.1-linux-arm64.tar.gz"
      sha256 "3cb6ddb0f922ed47de611d94a9756b5caeea48640cc6681bdb57be0fbf821f9a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.1/direct-runner-3.226.1-linux-x64.tar.gz"
      sha256 "55cc5e88e7946f0f075ceb00dd2c29d6f86b7f7bf2d5816cf59c2b57d2e031de"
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
