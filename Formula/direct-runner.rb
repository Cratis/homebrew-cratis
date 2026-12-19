class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.15"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.15/direct-runner-3.242.15-osx-arm64.tar.gz"
      sha256 "c8fbd06243689f6af128b50201a5bfec24d1e632a1657abcdce961ac7b8695ed"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.15/direct-runner-3.242.15-osx-x64.tar.gz"
      sha256 "ba1bbdc1e956caa3b8e3c3dc693ad3defc9f73864263709274cf0bed83b9b165"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.15/direct-runner-3.242.15-linux-arm64.tar.gz"
      sha256 "afa233dc87c433948e1e15b94c1f2bd162e4fbb7d65516d3a5984d90b2ecd73d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.15/direct-runner-3.242.15-linux-x64.tar.gz"
      sha256 "c433a716ff8d6de435c7c8ea9bd9f9fd1e6a413ab93a53853c57bddabc6e05c0"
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
