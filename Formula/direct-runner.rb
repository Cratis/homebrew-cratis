class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.258.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.1/direct-runner-3.258.1-osx-arm64.tar.gz"
      sha256 "e2d5bd970a48e504135e4cce274478919a486bd3a9a30ee7f61e089e09113861"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.1/direct-runner-3.258.1-osx-x64.tar.gz"
      sha256 "7adc817ec63c81ccf0ce7710f1248bec40116e0171675781b55947179a2839db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.1/direct-runner-3.258.1-linux-arm64.tar.gz"
      sha256 "04f84edfb3e840de9c406ebcc563b8fbc5bae5c9140d0662cff87d6f3e85708f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.1/direct-runner-3.258.1-linux-x64.tar.gz"
      sha256 "1e65fe1b07c093db23ad23bc9623d66c4ccdb4e7975d1cbce0b66fa22731d2b1"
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
