class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.265.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.1/direct-runner-3.265.1-osx-arm64.tar.gz"
      sha256 "c69a321d5cccade7c197df0f15c022a0398817f7d97cc4e10d1c9bbdd265baed"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.1/direct-runner-3.265.1-osx-x64.tar.gz"
      sha256 "935b8f229bfe0467a8ec968e622ee2a023676da6a58af5aa053a298d026c104a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.1/direct-runner-3.265.1-linux-arm64.tar.gz"
      sha256 "7d55c438541264ec243c2fd4697fee751f84f911693885d50888875b744a7250"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.265.1/direct-runner-3.265.1-linux-x64.tar.gz"
      sha256 "a04f4f6c3b48f9962979f8a615b8c6b2b09ac0500b10d3e3e21c861dea957d4c"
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
