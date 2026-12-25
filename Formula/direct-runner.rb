class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.264.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.1/direct-runner-3.264.1-osx-arm64.tar.gz"
      sha256 "06a98c2d2f0f39b4b63d6669a8b10cfc73d3b3adcfdfa3671dfcc822af2ca3d5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.1/direct-runner-3.264.1-osx-x64.tar.gz"
      sha256 "9c8b5dd350f6c3b45a92b05a20aabc74edd493a2edacecc7a3e262bc512feba1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.1/direct-runner-3.264.1-linux-arm64.tar.gz"
      sha256 "df071342aa032bf1b4fcaa9c0ebf4f80228208cbc2d1ee7166ffcf1b80cdc0bc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.1/direct-runner-3.264.1-linux-x64.tar.gz"
      sha256 "f0fc1bebb5994240b230c07d4936e9bce2e89f47e099900413d43924ad002c85"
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
