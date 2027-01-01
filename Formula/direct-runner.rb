class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.303.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.303.0/direct-runner-3.303.0-osx-arm64.tar.gz"
      sha256 "61642f24254eda7a600e59e7f594227b506883f7e5aae47f07d9768d2c83478d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.303.0/direct-runner-3.303.0-osx-x64.tar.gz"
      sha256 "bd9c1cea0f73f6045ed6f566a4a949d6727701b813dca0e772ade63e71738621"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.303.0/direct-runner-3.303.0-linux-arm64.tar.gz"
      sha256 "48fcdfe4e4f3385bbe3e6a3bba2f5ccbbb874c7d663d9c447c7fceb91d3caa5d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.303.0/direct-runner-3.303.0-linux-x64.tar.gz"
      sha256 "d97bda7840fc31a4364d8b6e63a21063c2574b1d154dd7da68b82374953d3aef"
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
