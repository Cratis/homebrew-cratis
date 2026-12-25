class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.266.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.1/direct-runner-3.266.1-osx-arm64.tar.gz"
      sha256 "829c6ceab5e8e464dc2d4b03ed39ba37cca7a276263a288996f2bbf348151d71"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.1/direct-runner-3.266.1-osx-x64.tar.gz"
      sha256 "7138d4c50667626acbd20d6dafddd1e1e29260195b73978cbb0d872c1f0c88fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.1/direct-runner-3.266.1-linux-arm64.tar.gz"
      sha256 "4c6b21a14ceaa054243deef8c4affadaf4611c12ed7eb2f771526990aba6a7b5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.266.1/direct-runner-3.266.1-linux-x64.tar.gz"
      sha256 "bdac5cd1c9ed53614b9e325bd716bb873b4589c98af5ec9a213bbd62bdd78d33"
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
