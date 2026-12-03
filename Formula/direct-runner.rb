class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.10"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.10/direct-runner-3.167.10-osx-arm64.tar.gz"
      sha256 "7c9050c9a19cea8a480e45585c5b78431f028f1b2992348ef91772dd0bbc4785"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.10/direct-runner-3.167.10-osx-x64.tar.gz"
      sha256 "062555316ea50669f67a24795001598cadb30cd8f06ce7b0855647ddf820c8d5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.10/direct-runner-3.167.10-linux-arm64.tar.gz"
      sha256 "7259d20a8532621d0abb5e56323246cbb61446a374f9782a164d0d247397878b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.10/direct-runner-3.167.10-linux-x64.tar.gz"
      sha256 "80b8db79babdd50a994c6785b39656de76804c08c2410f518a13c6db423942ec"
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
