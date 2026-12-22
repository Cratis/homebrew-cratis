class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.251.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.2/direct-runner-3.251.2-osx-arm64.tar.gz"
      sha256 "42cdb2308b3a942174190deb96cb8c2567b9176abbcbed2db7c3162082e8bab8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.2/direct-runner-3.251.2-osx-x64.tar.gz"
      sha256 "179175750e0930af8a2d8e3d47ba35ed4fe11aa1f8e4bd29f49f4b51832dceeb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.2/direct-runner-3.251.2-linux-arm64.tar.gz"
      sha256 "c28546e0e9920286f895320a726f9587c8a8ce7868139db090764ef8324dcda6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.2/direct-runner-3.251.2-linux-x64.tar.gz"
      sha256 "cfd09a2a0bb6b0082ce711f68109e13b860d40c753e3dd571f2ec5953e19cd5e"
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
