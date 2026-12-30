class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.293.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.293.0/direct-runner-3.293.0-osx-arm64.tar.gz"
      sha256 "24c847f777d4a0980ffdaaaed23acbec5e413edcdcdb67ebb0daf7a2ddcc2bce"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.293.0/direct-runner-3.293.0-osx-x64.tar.gz"
      sha256 "d4ab62df5b44b1580fcaa72f7cce7b7700124a3af64f9c2303ae2098bb797377"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.293.0/direct-runner-3.293.0-linux-arm64.tar.gz"
      sha256 "4600c3544ea72a01b18134c173f23bd94be3630d8794088f1b3959f01971b61a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.293.0/direct-runner-3.293.0-linux-x64.tar.gz"
      sha256 "4c1a53ce2dd4b3770daad0cb0026b6b8cdfb25461958bb0229106bbefe84c060"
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
