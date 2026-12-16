class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.231.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.231.0/direct-runner-3.231.0-osx-arm64.tar.gz"
      sha256 "8ba2cff2434bdc0ec3fc70132473fb501654c994d9dcd34baa47b4ff93819da7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.231.0/direct-runner-3.231.0-osx-x64.tar.gz"
      sha256 "d5bd3c5838144cc61a40dee84359bf1bff951264a2a6485f06493ad0da50e557"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.231.0/direct-runner-3.231.0-linux-arm64.tar.gz"
      sha256 "2ddb443fbe87d7b7c66e85f2070c374d3f33b97d78c818057039abf457667a68"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.231.0/direct-runner-3.231.0-linux-x64.tar.gz"
      sha256 "7157e61ae94b3a4d420f83fe14dc41a773a1d7a15645809a8697694b5e8a600e"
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
