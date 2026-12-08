class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.9"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.9/direct-runner-3.184.9-osx-arm64.tar.gz"
      sha256 "51fced19d378bfe4e8897ff1f0fa49df030d506e15895a78820431915bf444ec"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.9/direct-runner-3.184.9-osx-x64.tar.gz"
      sha256 "f255e9350a925e392f5b2bffb11fa72eef9243c39ff201bc6e63196dc1f28fd4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.9/direct-runner-3.184.9-linux-arm64.tar.gz"
      sha256 "5ead736c460a04f69f2cc044af332497780486584b8edc30427444c8e6bd224b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.9/direct-runner-3.184.9-linux-x64.tar.gz"
      sha256 "70e136e3654006ff32d5a737757808f4d9b35807b4c65d4a255615f150ac8336"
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
