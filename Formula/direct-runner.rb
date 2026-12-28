class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.282.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.282.0/direct-runner-3.282.0-osx-arm64.tar.gz"
      sha256 "afa11aab5ee7956938ee62fcab2692b9319117268f4a53476f7e555c0717c734"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.282.0/direct-runner-3.282.0-osx-x64.tar.gz"
      sha256 "1240d7e28dd414a4eee73eed81025261e447cd34b2f30fa6009706f94998a572"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.282.0/direct-runner-3.282.0-linux-arm64.tar.gz"
      sha256 "9bb97e077d6f43fe565e22d20dd07fff86bb0eb479f37e1365de33f1a14025f7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.282.0/direct-runner-3.282.0-linux-x64.tar.gz"
      sha256 "13b6232759c9534a85ed6fc64ed7def03382f760c12cc37240572926593dc16d"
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
