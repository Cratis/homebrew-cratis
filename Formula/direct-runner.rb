class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.308.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.1/direct-runner-3.308.1-osx-arm64.tar.gz"
      sha256 "1b2f100048d5d396002910de5951ab9c17c4b38b3219f8004d3794ea40e9f7fd"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.1/direct-runner-3.308.1-osx-x64.tar.gz"
      sha256 "f9ac75d40c096a8c743f3a6a2ea5710b14458e25fae9aa00066a626d9176535a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.1/direct-runner-3.308.1-linux-arm64.tar.gz"
      sha256 "6a8f3ba4390429ec873b60305d4cca87bdaa6b9c90190d7fcee1d53b763b85ad"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.1/direct-runner-3.308.1-linux-x64.tar.gz"
      sha256 "6bef000613b106dbe0eb0fad330693ce543528531bb32379fd76a6f7234b0ea3"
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
