class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.0/direct-runner-3.167.0-osx-arm64.tar.gz"
      sha256 "aacee31bb9373be770a266ec4e6dd6de9754f797a6e35024bed89e121eaa0905"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.0/direct-runner-3.167.0-osx-x64.tar.gz"
      sha256 "93cca51b0ddc71c2e0588b40697359eb1961109ea314a58b56a0b9f8c3aade98"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.0/direct-runner-3.167.0-linux-arm64.tar.gz"
      sha256 "09df4d3bdade586b1080775c70c3566e74986ed669e78ae70e11ecb9a940e4bb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.0/direct-runner-3.167.0-linux-x64.tar.gz"
      sha256 "46858757869944530d34cc10d667a033e72c4aa9d8f6c7714f6266f9c47d1cfa"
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
