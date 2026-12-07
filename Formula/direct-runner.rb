class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.181.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.2/direct-runner-3.181.2-osx-arm64.tar.gz"
      sha256 "b8edcffe4e6781aba68f3451d8dfbaad4c5b8e21a96771818891425e9b619b83"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.2/direct-runner-3.181.2-osx-x64.tar.gz"
      sha256 "a66f6e2e149ebfe6f0110dd462e23c3dd50f8c3bbe97fd826e358860b3b98165"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.2/direct-runner-3.181.2-linux-arm64.tar.gz"
      sha256 "7d833f2f9e1c5d1d7d3b46b85c97f5e5c46af65f2d579686adddd5b80563373f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.181.2/direct-runner-3.181.2-linux-x64.tar.gz"
      sha256 "68e2cb92aa17aea9b5a9a81c26b224e752ad05b07d86cb0b0987bcfad76a3608"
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
