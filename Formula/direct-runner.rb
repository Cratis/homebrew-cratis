class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.307.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.1/direct-runner-3.307.1-osx-arm64.tar.gz"
      sha256 "9a372dc3298d9d1ce84c0ed67c66c9546be24c3e7ead94e34b0b85380b132fd9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.1/direct-runner-3.307.1-osx-x64.tar.gz"
      sha256 "dfce601f48e89413f52eff5dd94a414ab03d8a64a3368cbdea9b5d53d8503cc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.1/direct-runner-3.307.1-linux-arm64.tar.gz"
      sha256 "278cc2fbf8440fa771c1e2d58424d851e276a15e0b4b0efe5bd56de3d0fa5062"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.1/direct-runner-3.307.1-linux-x64.tar.gz"
      sha256 "7d494cde59bdbc2be6c8198a0edbfebfcb6bbf3621995d88e0e8ce88629df1f8"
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
