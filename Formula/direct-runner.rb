class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.224.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.224.0/direct-runner-3.224.0-osx-arm64.tar.gz"
      sha256 "a85c5b54233673dfaf210494512d29fdefddf7f73c9decb7a42ed8f4d34116a1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.224.0/direct-runner-3.224.0-osx-x64.tar.gz"
      sha256 "26fdcb8e236c3e3aa59835adb0131cbeded5fdf2680d70c84423e474522c71f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.224.0/direct-runner-3.224.0-linux-arm64.tar.gz"
      sha256 "80fc403ce4e85841d7128a759f14888313232af1c9b20d731a3972fb61b0c5e9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.224.0/direct-runner-3.224.0-linux-x64.tar.gz"
      sha256 "313da91531dc4c2ce07ae5b4f71d012f2f7ed0f25f2c2be4a688b79675fda0f8"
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
