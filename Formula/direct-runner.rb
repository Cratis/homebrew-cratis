class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.222.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.222.0/direct-runner-3.222.0-osx-arm64.tar.gz"
      sha256 "28ac69cb3020bb1df86ec0834511f12fc3d100e3cbb2fffc14dbe50dcdf07161"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.222.0/direct-runner-3.222.0-osx-x64.tar.gz"
      sha256 "8c3efe196072801581f2bb820793bfcf77802ab99d2f68e4ecc155d69924e627"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.222.0/direct-runner-3.222.0-linux-arm64.tar.gz"
      sha256 "2815d3c7034247c7dbb821cd3046b084350db30bde687c5a07064db87c63dfee"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.222.0/direct-runner-3.222.0-linux-x64.tar.gz"
      sha256 "168c3ae46527d6efa364d71a080a57da6d514958d761ea75d1141910fb43e77f"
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
