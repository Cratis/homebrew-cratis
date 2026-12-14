class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.217.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.217.0/direct-runner-3.217.0-osx-arm64.tar.gz"
      sha256 "ea72f02da3bff68958c32b0a051db598fc29206a1d749dc779c01687fdbb5156"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.217.0/direct-runner-3.217.0-osx-x64.tar.gz"
      sha256 "38f45588fd3b911f0fd499bb6945b6d461d37272fb054a01597ce6961f9fbb54"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.217.0/direct-runner-3.217.0-linux-arm64.tar.gz"
      sha256 "cd7faa9345e5966cd38371f5fe84e65f2df6607dd58c714c11b52c865a7df2b9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.217.0/direct-runner-3.217.0-linux-x64.tar.gz"
      sha256 "28ecd49156cda966c305357af1eb25bcecbc531cb575929bbd6277419b5f1ddc"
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
