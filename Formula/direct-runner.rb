class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.1/direct-runner-3.280.1-osx-arm64.tar.gz"
      sha256 "3bd3a70fa3173e7c55866ceb5266cbf0784a4adf1df667a29b014847eeac90eb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.1/direct-runner-3.280.1-osx-x64.tar.gz"
      sha256 "b576633ffd5c97f9fce3af2acae553da2f94b7395f9da1a4a0a2a43dcdd6bf61"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.1/direct-runner-3.280.1-linux-arm64.tar.gz"
      sha256 "70ea5142ea57f98a9a3d1ee891be90e6a3645eb15bfbd803320097ac4de1a925"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.1/direct-runner-3.280.1-linux-x64.tar.gz"
      sha256 "e75f57d63ee646ec88e620ca412a28f6d8f0a07b42242e5e546e814cc8420626"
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
