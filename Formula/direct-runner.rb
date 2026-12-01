class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.163.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.1/direct-runner-3.163.1-osx-arm64.tar.gz"
      sha256 "7e1c75a1907f33c105aac0285ad6753e19da9e201819a5c087dc40ea22643b0c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.1/direct-runner-3.163.1-osx-x64.tar.gz"
      sha256 "a5f306a2e764402259012553b0d5fd1ba28a2678b4ec5cc79a1a6646049f9291"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.1/direct-runner-3.163.1-linux-arm64.tar.gz"
      sha256 "d603f390bab7e610bce4d3014f0fabe573658058b6d10298e71bd0f11f56c34d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.163.1/direct-runner-3.163.1-linux-x64.tar.gz"
      sha256 "9258593b560c618bdcb674e8dbc4b39a64695356771c9f36d0b35fe3e9115ca1"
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
