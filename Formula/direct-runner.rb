class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.273.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.0/direct-runner-3.273.0-osx-arm64.tar.gz"
      sha256 "a456b6d8ecefa3bb839c18f3a690f75b5028e49e80a4d07908d93a12791f8a33"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.0/direct-runner-3.273.0-osx-x64.tar.gz"
      sha256 "faeb3d1ea0730db5c06d8ddbcfdfcc9e11fa3a7b330e147c6bc6c02e36d2271f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.0/direct-runner-3.273.0-linux-arm64.tar.gz"
      sha256 "c51bb11f7bbe86bbcea6ee09d6daa4488b16fa3dd0e6e4dfa7b5f0d62b64bc7f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.0/direct-runner-3.273.0-linux-x64.tar.gz"
      sha256 "0ab2cadce5f622cbfd9f80456ea6dd8eb11206c96ca1667db63bf12b0f330073"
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
