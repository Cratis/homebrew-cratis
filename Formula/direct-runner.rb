class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.258.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.2/direct-runner-3.258.2-osx-arm64.tar.gz"
      sha256 "5c6f2ed3b6502411eb37c590dbe431c68668f6a3943c5a5855fe509f59ed5af9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.2/direct-runner-3.258.2-osx-x64.tar.gz"
      sha256 "aa0bd5d3b2c03bea71abde9f31dcfe672e2d8ca6c58127c1d08fac5224a5a8b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.2/direct-runner-3.258.2-linux-arm64.tar.gz"
      sha256 "b7cf3c07e7ee09501b603ed2dafdbe872bf6073fdbeb32dae321ec2644572bcb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.2/direct-runner-3.258.2-linux-x64.tar.gz"
      sha256 "958ec18f19a56cf1d7ea8b1307f3cebc4c5e240cd6396c8d71c3b9e855036ac9"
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
