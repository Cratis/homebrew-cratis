class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.304.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.304.0/direct-runner-3.304.0-osx-arm64.tar.gz"
      sha256 "05e3309d578ba59fd239e10d0bea16924b13775e591e6b973a532ded77801d18"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.304.0/direct-runner-3.304.0-osx-x64.tar.gz"
      sha256 "fe8ca03b49a2c5cefe3548c2c347b7a86cc3fe82ead52e464d0b4b81b8ea9d7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.304.0/direct-runner-3.304.0-linux-arm64.tar.gz"
      sha256 "29d71f622fb11c8860b045e0cbf3e1f5e1b9d840486d383f51854fb58c3a1b9c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.304.0/direct-runner-3.304.0-linux-x64.tar.gz"
      sha256 "091978693529511fcaa4185ab531ef1eab3da67fd214265a09355f21fc0b6070"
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
