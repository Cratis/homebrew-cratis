class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.164.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.1/direct-runner-3.164.1-osx-arm64.tar.gz"
      sha256 "3f8f67ad82ad926edbdc2eb02559f74f18e75ef7fdee91bf7f157777e9234db3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.1/direct-runner-3.164.1-osx-x64.tar.gz"
      sha256 "2a7de286204985ca5b002f3dc79028702caeb0630ddb80d37af9b64d7e5cf35b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.1/direct-runner-3.164.1-linux-arm64.tar.gz"
      sha256 "7dcee8145a6765446851396959c78ac817b38f5029c49a7c037d05f01972f8da"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.164.1/direct-runner-3.164.1-linux-x64.tar.gz"
      sha256 "400acd0eb33644d5b7bcaba7087ef79701d94e8e19473ae9a58c5ad0c4860ede"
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
