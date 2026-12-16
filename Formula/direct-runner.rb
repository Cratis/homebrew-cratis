class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.234.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.1/direct-runner-3.234.1-osx-arm64.tar.gz"
      sha256 "f3f013e7089dfb480e4b388f3f75ab3502f8fb01a3478f91dc7dacf2ea1760e9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.1/direct-runner-3.234.1-osx-x64.tar.gz"
      sha256 "1c36dab97c4d704435be2cbed50e9ed3be351376c07244b9c0094f152293bcce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.1/direct-runner-3.234.1-linux-arm64.tar.gz"
      sha256 "227c046f125a1f2e75ffc98552c7ace2b3f6889fbf788be2526b312e2e9d00c3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.234.1/direct-runner-3.234.1-linux-x64.tar.gz"
      sha256 "7bcdd4eab445bc788655c8e7fc2082d6aecc506a20d8be9becdc0e9848d92be5"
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
