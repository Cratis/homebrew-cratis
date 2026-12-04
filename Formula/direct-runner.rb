class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.173.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.0/direct-runner-3.173.0-osx-arm64.tar.gz"
      sha256 "539e6b2d74443d28547ccfe599c1ca7287abbf270b558c500f10c3445b615c02"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.0/direct-runner-3.173.0-osx-x64.tar.gz"
      sha256 "116c23c1de7883ca7a6b74a1098c113d2e4cbac8ad937358c230fa700ec829a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.0/direct-runner-3.173.0-linux-arm64.tar.gz"
      sha256 "0d0b38ba23ffd3c635fef5cccca265cdbf92b3f5cb46b8252e614093b9605de0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.173.0/direct-runner-3.173.0-linux-x64.tar.gz"
      sha256 "7c6e74c163420d954ae1ab579a0746cb77ef59e5fed3599263584ac3ec85c4e4"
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
