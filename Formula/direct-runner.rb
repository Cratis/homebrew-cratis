class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.1/direct-runner-3.242.1-osx-arm64.tar.gz"
      sha256 "9e70ae6afffc16d6fe17e8e7f1286f173bdfdadf7457e73c520c92efbdc161a4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.1/direct-runner-3.242.1-osx-x64.tar.gz"
      sha256 "3ad083b7de62f5dce0713f7368b09ffca83275a74090f6ed34bfce7aa339ed0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.1/direct-runner-3.242.1-linux-arm64.tar.gz"
      sha256 "a35b3aaa9010c31010a3b6fda44e8dde599aa1a51bc9fcc82bb46cb6439f48a0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.1/direct-runner-3.242.1-linux-x64.tar.gz"
      sha256 "fa2d29054409fa0898a4af93e330b89a20cd9647359a4ae221557a4b9f6cf540"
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
