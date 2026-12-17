class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.239.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.1/direct-runner-3.239.1-osx-arm64.tar.gz"
      sha256 "be1014151069b522685055fdf2a26b67a76d2c468df454c2c21973a5194239e7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.1/direct-runner-3.239.1-osx-x64.tar.gz"
      sha256 "79c7e538491b248cfb9e77398f01eac16bcc3bbb7885a70d8e0c886803f09443"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.1/direct-runner-3.239.1-linux-arm64.tar.gz"
      sha256 "2ade2e1abf74dec44a6a5233dc260bb03f9812d9583f16d302a067905dc259a5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.1/direct-runner-3.239.1-linux-x64.tar.gz"
      sha256 "b79b93e85ad3250667d2c3a1007012657489bdf2832676e5f453601eebf4cd2f"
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
