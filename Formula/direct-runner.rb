class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.154.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.2/direct-runner-3.154.2-osx-arm64.tar.gz"
      sha256 "44e8523863dd26821d70a41681253f1fb926778c3a0b8b283bd3b926d4cfde50"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.2/direct-runner-3.154.2-osx-x64.tar.gz"
      sha256 "c39b28dbaaa0c862d97cf2ca37df78a8afeee30556c4aec2d12cd3ff1f42cda6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.2/direct-runner-3.154.2-linux-arm64.tar.gz"
      sha256 "d13245aedd2c9a14b5a1814da1af6a4656e0bef50558e9879d5334001b7fe0e0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.2/direct-runner-3.154.2-linux-x64.tar.gz"
      sha256 "0bd9d9ee8bd75ce0a7bddfbbdd661fbb1c8ca39ac1399684af0d27fc94c242e3"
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
