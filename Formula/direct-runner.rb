class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.298.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.298.0/direct-runner-3.298.0-osx-arm64.tar.gz"
      sha256 "88cdd1f78105bccc874ec4e98fff2d410c9b66aa61ce685be1f78070ddb0cde0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.298.0/direct-runner-3.298.0-osx-x64.tar.gz"
      sha256 "8ef5eeafe89e464a094e345331d77530707ba594adeaa95588aec9abfbce663b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.298.0/direct-runner-3.298.0-linux-arm64.tar.gz"
      sha256 "045eb4e1be27588c0350a9cebbfa912b2e53020a208600413de930f5e0bb3cf2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.298.0/direct-runner-3.298.0-linux-x64.tar.gz"
      sha256 "96f07c9423c176135e1c6eabe8bea4555f042bfba3fa92aa1a673c88b14768ba"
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
