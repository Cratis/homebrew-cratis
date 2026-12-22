class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.251.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.1/direct-runner-3.251.1-osx-arm64.tar.gz"
      sha256 "7385e944d14505b5c274722ff12a65581e1f078f22875de866a4057eefe50f1c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.1/direct-runner-3.251.1-osx-x64.tar.gz"
      sha256 "f52f794b1635044ef2f0aa4ccbcd134e2a492d5e1ce14395722f60e00abc78a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.1/direct-runner-3.251.1-linux-arm64.tar.gz"
      sha256 "be42ea5fb0ccc80c7d89cf906bd225fb28be1f2061782ac9245f63370e5153ce"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.1/direct-runner-3.251.1-linux-x64.tar.gz"
      sha256 "47788d45b0a32156f8d9757114f8ff29a00e31a430ae450ce867ee03c8e58e1d"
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
