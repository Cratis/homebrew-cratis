class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.247.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.1/direct-runner-3.247.1-osx-arm64.tar.gz"
      sha256 "8fa2ef375ea0dc53314735881d5562e3465bfb6ceb04e500f5449242a3b327b4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.1/direct-runner-3.247.1-osx-x64.tar.gz"
      sha256 "4394a96264c5bd870ea9ac460415dac878889197990ca83180b5a64796bcfa40"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.1/direct-runner-3.247.1-linux-arm64.tar.gz"
      sha256 "4ad08afb4233cb5cc4796af4b2b291884e0610e4f0369ab2eddc118f4be58c44"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.1/direct-runner-3.247.1-linux-x64.tar.gz"
      sha256 "afdf6ee3f8b4b1ab3fbbf541d5b9092fd6c2bcd00996f446db14f2af5ff11229"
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
