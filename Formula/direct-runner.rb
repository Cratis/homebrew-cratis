class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.270.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.0/direct-runner-3.270.0-osx-arm64.tar.gz"
      sha256 "5a490df1923ca4b4d86efc8b40f45dee09f2c4d8bf754f9e67b481163da278cf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.0/direct-runner-3.270.0-osx-x64.tar.gz"
      sha256 "dd40ccb6e7717573f01f86341456ae4b87e08c2cbbc432e6c2803ef03d3e4a34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.0/direct-runner-3.270.0-linux-arm64.tar.gz"
      sha256 "11caa798831a4a3ba0f7504e6ab372c831d66750484055d0095639a8d3f6476e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.0/direct-runner-3.270.0-linux-x64.tar.gz"
      sha256 "cc4aee1609f06614f4ec89459aa579effb9ac5679fbe6b2b8889f4219e0c5ec9"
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
