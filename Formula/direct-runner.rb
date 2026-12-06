class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.180.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.180.0/direct-runner-3.180.0-osx-arm64.tar.gz"
      sha256 "6fdab99d5e6249e95090b302fc49530f1cef9a8e9279500172df3835cea672ad"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.180.0/direct-runner-3.180.0-osx-x64.tar.gz"
      sha256 "23a8d1a8295ecdc8886aae587af6ced19da2763243803519915260f0b461d0ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.180.0/direct-runner-3.180.0-linux-arm64.tar.gz"
      sha256 "f32d696bd231253b98242aad4e660aab7b9df1766b417603230167585d5730b3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.180.0/direct-runner-3.180.0-linux-x64.tar.gz"
      sha256 "b9de2f62b8853f2667b00b0198ed3fdab2f25bbf46ad0641c394735cd66d3556"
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
