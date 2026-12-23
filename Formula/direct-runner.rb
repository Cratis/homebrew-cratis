class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.258.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.3/direct-runner-3.258.3-osx-arm64.tar.gz"
      sha256 "3ce99145cc23018ad428dd47864970826f8820b84a8cab46245e10157a140d84"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.3/direct-runner-3.258.3-osx-x64.tar.gz"
      sha256 "66df5adcb1436475a1f03ab293db9d31737801abe34a2eea87de40082560c817"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.3/direct-runner-3.258.3-linux-arm64.tar.gz"
      sha256 "c213187fc9706546cb6a62cbb42ef40e08551d9a5d31fb3115f170c3129f3eca"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.3/direct-runner-3.258.3-linux-x64.tar.gz"
      sha256 "c2e7c17ebd17c9141f9e479be17c30bdac9746a9f40a53c4023f9915db6b6fa6"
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
