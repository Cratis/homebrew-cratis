class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.161.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.3/direct-runner-3.161.3-osx-arm64.tar.gz"
      sha256 "b3b57613a0c161c574ec8907f1d71d98369aa7ccc7b22411cadabe605bfed0d4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.3/direct-runner-3.161.3-osx-x64.tar.gz"
      sha256 "21abae99571524bb5ce2d8f60c29e491349b9e644122ef7498d2460aab997f20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.3/direct-runner-3.161.3-linux-arm64.tar.gz"
      sha256 "1a9905369041817b740e33d9e3c7fcfafebc688c0f5758c128565ff3d9dbc813"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.3/direct-runner-3.161.3-linux-x64.tar.gz"
      sha256 "0ff2d25cd14ad70696b578835cd2e5636fe6fee3abbcd05d1805f1c7ced688c5"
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
