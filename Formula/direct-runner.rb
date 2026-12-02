class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.164.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.3/direct-runner-3.164.3-osx-arm64.tar.gz"
      sha256 "6680ff5c1faef5cae6ff3db314236fb31759fe7d873123dbd1c44bec8f378e89"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.3/direct-runner-3.164.3-osx-x64.tar.gz"
      sha256 "600e94aab1593bdc35a9a6f23af31ec03d2fbd226fd2a7e399ec922b3c2bc38f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.3/direct-runner-3.164.3-linux-arm64.tar.gz"
      sha256 "b7f94951212357ded0aadac0d0fcd9bc089a9216e32e5f8784ed61d866c2c199"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.3/direct-runner-3.164.3-linux-x64.tar.gz"
      sha256 "0c4e10655035d7a5c42837b41fd6129dbaaf5ecc676635ba98d8d22d4c927682"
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
