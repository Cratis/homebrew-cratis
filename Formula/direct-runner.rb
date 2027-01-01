class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.307.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.3/direct-runner-3.307.3-osx-arm64.tar.gz"
      sha256 "3460ee0f3ce6ad12c019173ba55c7b9928f0d86937040679cb51890e6048dd48"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.3/direct-runner-3.307.3-osx-x64.tar.gz"
      sha256 "bcf838bea38ebb241bf04ea6949d9f0d320f0c045472904f8888158eda79530c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.3/direct-runner-3.307.3-linux-arm64.tar.gz"
      sha256 "7a78f045c7619c17743cb26e704dedc92092ef2e60e78a4c780f3e7a3a5207dc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.307.3/direct-runner-3.307.3-linux-x64.tar.gz"
      sha256 "f175d56c3a09240607432f7323eb6a98d371f8d9edc280ace0606611237e71b7"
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
