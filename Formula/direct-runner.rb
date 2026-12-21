class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.248.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.0/direct-runner-3.248.0-osx-arm64.tar.gz"
      sha256 "53bb73d7084c1d042a308a2ecb745e701f8773bb7837d8ab1b25b40632af945b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.0/direct-runner-3.248.0-osx-x64.tar.gz"
      sha256 "3966cc7dc7fd235023b52ea4f17575b3b8d4d910149addeba996da0f5912cdf5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.0/direct-runner-3.248.0-linux-arm64.tar.gz"
      sha256 "35717fcfcc18c7f8dd36ba82eedc6b60791f6d3df1b8878343e13f2bfe68e970"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.248.0/direct-runner-3.248.0-linux-x64.tar.gz"
      sha256 "b94da28333269d3218bc78bbde7e5aba8e00b1227a22fde9f9f8daa0a24f7c71"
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
