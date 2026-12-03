class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.5/direct-runner-3.167.5-osx-arm64.tar.gz"
      sha256 "c842b34660c96e6c99fbb421d700db5f453485c4ed6fd97c833ab80c5396607e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.5/direct-runner-3.167.5-osx-x64.tar.gz"
      sha256 "6053e944f894bbd631d7aa0b5180212947600f5af10e47a8f54339aa936b5bbb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.5/direct-runner-3.167.5-linux-arm64.tar.gz"
      sha256 "e196b09ab85c6f0eece74ffb08e4c04f1a574cfaacb998e467d9290a5477d707"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.5/direct-runner-3.167.5-linux-x64.tar.gz"
      sha256 "39a8b58ad45bde19ca63a5f74cead6ed5d395045e6dc221add111f43d5d9aa19"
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
