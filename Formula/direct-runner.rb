class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.274.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.0/direct-runner-3.274.0-osx-arm64.tar.gz"
      sha256 "2fcff4bacb04cba3947ed991b0c7cc9a212036375c216f9ba81f3fc6ed66380d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.0/direct-runner-3.274.0-osx-x64.tar.gz"
      sha256 "7a1dca94b553ddd8c3cb651baa2bfbc68d473e587a7e99812a93b4d9095dfd76"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.0/direct-runner-3.274.0-linux-arm64.tar.gz"
      sha256 "e453c22e1fdcc61fdf4984e3c3a3fb9148975738419457a9afe02a41e9ff5cb6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.274.0/direct-runner-3.274.0-linux-x64.tar.gz"
      sha256 "518fc0a9c7eb86602020ec5c70a96946d6c35456b7d80070bd253904f31f5290"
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
