class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.3/direct-runner-3.243.3-osx-arm64.tar.gz"
      sha256 "7ca7587973220c22efade19766e316fed3d55cd0b2dfd33ded7bd07347d28bed"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.3/direct-runner-3.243.3-osx-x64.tar.gz"
      sha256 "f82bc4ccfe443c2c78b9320faa4fea0fb3ce603d0d0b5e5431d7865d81ceb700"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.3/direct-runner-3.243.3-linux-arm64.tar.gz"
      sha256 "e759c9f20cda41172f7a8f3e872f97aa7db8521c92a72fe8f7fefe60bd4a9ed4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.3/direct-runner-3.243.3-linux-x64.tar.gz"
      sha256 "a4f51d8a4ffdbd13ec754ed068f94ea296c28e21e420338a3b16172bb08172f8"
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
