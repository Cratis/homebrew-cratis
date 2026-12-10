class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.187.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.0/direct-runner-3.187.0-osx-arm64.tar.gz"
      sha256 "430e6d5ab386da0aaac269576604fed70c110acaaa61564d83b7b74df75378a0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.0/direct-runner-3.187.0-osx-x64.tar.gz"
      sha256 "174ad1a91caf67ff06d03f99df0315fc8977b02114521dfdb3651404e9ed2420"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.0/direct-runner-3.187.0-linux-arm64.tar.gz"
      sha256 "7232132916430d917e5344889daa8bde5e39933a00d017b758b804bd946d2c87"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.187.0/direct-runner-3.187.0-linux-x64.tar.gz"
      sha256 "7955e2a51bceba1e8f778ef758382283db52b91864b49f3bbd61f83279d73ce7"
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
