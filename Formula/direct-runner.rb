class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.301.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.301.0/direct-runner-3.301.0-osx-arm64.tar.gz"
      sha256 "03205546ce0ef9d24dcba74680de5ab79ddfbe3fbb3c2c884272e435f0cca2fc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.301.0/direct-runner-3.301.0-osx-x64.tar.gz"
      sha256 "6e35f5e93dc6c6d484d53d7c613ff3ca802809f103f1da304853ec353ac0b40c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.301.0/direct-runner-3.301.0-linux-arm64.tar.gz"
      sha256 "4ea35ed69755a95fe9798a31516838fc1e1955c08ca077a7ed34318df5928b7e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.301.0/direct-runner-3.301.0-linux-x64.tar.gz"
      sha256 "a42df69389a49e5d17d10a3da066d2d08dfc4d332ab0cb7cd226de67016b99af"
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
