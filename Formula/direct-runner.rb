class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.260.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.3/direct-runner-3.260.3-osx-arm64.tar.gz"
      sha256 "211a4f0f259069eb98acb063b9ced2e9de5ce82b0689ae3696b8205d373bc37f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.3/direct-runner-3.260.3-osx-x64.tar.gz"
      sha256 "3b93dcf79e14d61b29003f8a561ae1e98e342fdf2575a06568a01357507d7372"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.3/direct-runner-3.260.3-linux-arm64.tar.gz"
      sha256 "7c0cc63c2c7b2d59cc5a4c53ac8324ba1311336e4c1cdaf85ba7baeda51951c6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.260.3/direct-runner-3.260.3-linux-x64.tar.gz"
      sha256 "9859d1e5a983348712782e5c7ee7816eee9eabcfbfd6192611969cb1d1cca6f5"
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
