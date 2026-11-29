class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.156.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.1/direct-runner-3.156.1-osx-arm64.tar.gz"
      sha256 "58e727a6db90e26b25d324cd7d3a44dbde4a12983b78a9dc1ebdac79dcf67a03"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.1/direct-runner-3.156.1-osx-x64.tar.gz"
      sha256 "9cc631b5e934ccc3edd8d62fa4fb9ed6f51b38724de2ddcb91a54d503b5caa32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.1/direct-runner-3.156.1-linux-arm64.tar.gz"
      sha256 "e090aef415b5c51e7879b0268d8e570b0d623d340db912302ef1826080068722"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.1/direct-runner-3.156.1-linux-x64.tar.gz"
      sha256 "13fe735c4928f4ab58f786073bb0abfeeea699230667d2f6c36f35a99dfe67c2"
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
