class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.6/direct-runner-3.185.6-osx-arm64.tar.gz"
      sha256 "4ddbe39ee24eeb45875aaf532edcb85121f927ef22a22341f1567ed76b67c7b7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.6/direct-runner-3.185.6-osx-x64.tar.gz"
      sha256 "2510eba9f01663c472fca57158b891f1994b40a1b5d6cf829d6f642fece2443b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.6/direct-runner-3.185.6-linux-arm64.tar.gz"
      sha256 "5a587904044d41aaa915c89ba842fd640f32bc159ea7ebc6e4506e705d52f82a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.6/direct-runner-3.185.6-linux-x64.tar.gz"
      sha256 "d7dcd7574c8d08c9dd18fe7f709f6d2ca3f3da9277ad487ee2d574477ca15bee"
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
