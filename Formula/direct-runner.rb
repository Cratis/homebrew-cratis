class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.244.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.244.0/direct-runner-3.244.0-osx-arm64.tar.gz"
      sha256 "73e7d7418059f9d02f283ab0a303394f22ae7d35fc4848b6bef207210f2ff3d8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.244.0/direct-runner-3.244.0-osx-x64.tar.gz"
      sha256 "d26b78972c81638e761b0c984097488ba8ce363579a2d7d3671d670b78c40b7f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.244.0/direct-runner-3.244.0-linux-arm64.tar.gz"
      sha256 "644f768d050f26bbded2ed04d959b56201e91fd080936afd35b61bb5191fbb0b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.244.0/direct-runner-3.244.0-linux-x64.tar.gz"
      sha256 "e41a194183601231fd55ecbf4f8ef79ffdd5b1d0fa385ef814cd81e0848362d1"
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
