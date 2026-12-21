class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.248.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.3/direct-runner-3.248.3-osx-arm64.tar.gz"
      sha256 "7da0cba902cdc9bbc10c7291d61d5f61f54667390e1202daada436c3b576dd82"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.3/direct-runner-3.248.3-osx-x64.tar.gz"
      sha256 "1eaf4c09c8c4ac920681b0b9defe36af2898929e81c1fb88cbbaf596de1305ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.3/direct-runner-3.248.3-linux-arm64.tar.gz"
      sha256 "509f8a46ad9e6705b0d48a30b58955790d66573ce7263e455b551e3697f3c513"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.3/direct-runner-3.248.3-linux-x64.tar.gz"
      sha256 "75d058e3338c9d8089df8eb3257da55b254da87391d4de06965d59f27b18b37e"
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
