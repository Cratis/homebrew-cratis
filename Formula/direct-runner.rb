class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.226.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.2/direct-runner-3.226.2-osx-arm64.tar.gz"
      sha256 "b230fc716314a0f8f372ceb54fdda6347554a39504fa598b4a9e53567d64491d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.2/direct-runner-3.226.2-osx-x64.tar.gz"
      sha256 "e0511a083b6c53c779499ed269f14441bce8fd9cb79fa029b622bf01a6ed1490"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.2/direct-runner-3.226.2-linux-arm64.tar.gz"
      sha256 "1030d22b7519ccc92370d7b691de630079548e424bf9235e1be64110dc554f4a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.226.2/direct-runner-3.226.2-linux-x64.tar.gz"
      sha256 "ffefce1a7ca91b4c883ab70cd1572dadf80a21d6f67fc1cbd2952b87f15debe8"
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
