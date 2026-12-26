class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.274.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.1/direct-runner-3.274.1-osx-arm64.tar.gz"
      sha256 "35129a7012f8d36d8a20c16d311bc0a32d5a9fc693349c7ade8ec7deab5aac0d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.1/direct-runner-3.274.1-osx-x64.tar.gz"
      sha256 "a27109edfd68b4040954c8a8f382f5f442776d9c7bcdf50bb48d3c3eeb2788b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.1/direct-runner-3.274.1-linux-arm64.tar.gz"
      sha256 "198bb1054fbdf2471facd576c4d01c45451368515678c7154073b0d80a579bdf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.1/direct-runner-3.274.1-linux-x64.tar.gz"
      sha256 "f6a59e72f7c158ca468111f1cdd344dc8924a3afe5f382c49d8fd5ad69b372b8"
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
