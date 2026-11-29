class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.155.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.1/direct-runner-3.155.1-osx-arm64.tar.gz"
      sha256 "78d40ba6bfb57ae44c0d41f5773bce0f8071581f1d7810cda5298726082a6a11"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.1/direct-runner-3.155.1-osx-x64.tar.gz"
      sha256 "327d8751d7f24c0ad34fe9dfeef5675c016b62766b7e2486a76290aabe4c173a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.1/direct-runner-3.155.1-linux-arm64.tar.gz"
      sha256 "c37b0583d8ae981fe5fdf4fcd72e3276a38df73914b60e0015c39e3c7b8585ba"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.155.1/direct-runner-3.155.1-linux-x64.tar.gz"
      sha256 "f4b3e1b596025a0e7b01768464ea1951333ca66e09c6acc3271bd85120ef3d34"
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
