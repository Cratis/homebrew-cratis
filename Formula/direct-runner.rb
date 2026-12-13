class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.204.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.0/direct-runner-3.204.0-osx-arm64.tar.gz"
      sha256 "23e77415c773ddfffb684396d20cb45575c63c1e5d33cba9e0c9e78b21551222"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.0/direct-runner-3.204.0-osx-x64.tar.gz"
      sha256 "572e2bebcc5798def345a54d4dc9d4da75079d393815ede3cf8f9357c4520722"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.0/direct-runner-3.204.0-linux-arm64.tar.gz"
      sha256 "7b53c235bcfbddc2f49af5e197193c1b23c082c152cf949448fd2c14cbc7ebb4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.204.0/direct-runner-3.204.0-linux-x64.tar.gz"
      sha256 "8b426361257953c7744a80938d4583b403f607a2c89ace457aeedbd14c3f9020"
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
