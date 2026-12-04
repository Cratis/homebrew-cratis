class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.170.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.0/direct-runner-3.170.0-osx-arm64.tar.gz"
      sha256 "238dce95b4b3670e2cdd5bdd5a05cbf3461b4aaf60a06c29cb06491d026f9493"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.0/direct-runner-3.170.0-osx-x64.tar.gz"
      sha256 "58cda7e8a81316cca95e039cf5d0d7fd40967ec9e7dd4de42ac2d4e79faa1d49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.0/direct-runner-3.170.0-linux-arm64.tar.gz"
      sha256 "f2ebffb76bd58aa2b189333e289dde18874da9ee309761ee4b6487be56db92ea"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.0/direct-runner-3.170.0-linux-x64.tar.gz"
      sha256 "a8a3f63e30141ae15f82a4ea0123576ede9674d79d9c6189319d787f0d396a23"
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
