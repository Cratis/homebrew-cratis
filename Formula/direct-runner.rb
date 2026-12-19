class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.14"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.14/direct-runner-3.242.14-osx-arm64.tar.gz"
      sha256 "6f7493067919affd6a2c21a5707d5df897c0c71d999dbd1b2a6a41a1b302a150"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.14/direct-runner-3.242.14-osx-x64.tar.gz"
      sha256 "b0ddae5122416235f16dba51af0c774c8d6844d3264545837c8f2f575b661043"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.14/direct-runner-3.242.14-linux-arm64.tar.gz"
      sha256 "8e0a8151501f3fa9408c08f7a9b607c2f19de4449bf27d73b98840c6354d0774"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.14/direct-runner-3.242.14-linux-x64.tar.gz"
      sha256 "1a34d828cb1cb83a0c68cc5e6edf87d642058285959c42898de96e83baae2159"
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
