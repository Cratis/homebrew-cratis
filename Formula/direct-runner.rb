class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.158.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.2/direct-runner-3.158.2-osx-arm64.tar.gz"
      sha256 "ea564301f9cf5a1d24c47d4267be95dfe1dba1161f3d602c33093fa0f1c74de7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.2/direct-runner-3.158.2-osx-x64.tar.gz"
      sha256 "60ec880d68ad6bb3579bf512e5786ae864432a6a74648010e5cb14379d39244a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.2/direct-runner-3.158.2-linux-arm64.tar.gz"
      sha256 "929b7adf8763d5b7dd765b8af4feacc61e609fff318b3f0359c698ad009dfe16"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.2/direct-runner-3.158.2-linux-x64.tar.gz"
      sha256 "7132f6b3ae1f6f67acadc13d5b3697921abeaad275372d0870c12a227bc278d5"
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
