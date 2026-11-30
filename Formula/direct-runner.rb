class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.160.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.0/direct-runner-3.160.0-osx-arm64.tar.gz"
      sha256 "c59f02e6ba6bcb81f37d62bd706ad257790fda9f99b023fd14090a637886851c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.0/direct-runner-3.160.0-osx-x64.tar.gz"
      sha256 "17a210c33af6786d7707e04e100e79079c50cf781e95cc484bd3748c6c13be63"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.0/direct-runner-3.160.0-linux-arm64.tar.gz"
      sha256 "74a5f413eb3a8ea14a78b3319741535433aede4993419714f5bb1d10bed0c5f9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.0/direct-runner-3.160.0-linux-x64.tar.gz"
      sha256 "0af1869661d9b193c165145d74949abd1e0fdd06b2e35c21861c985f8c05b6af"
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
