class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.172.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.1/direct-runner-3.172.1-osx-arm64.tar.gz"
      sha256 "fdb52d7e9e593398e19a4e2e4e3e6aa3c5d03c404c8f74cf19040d1b80428e03"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.1/direct-runner-3.172.1-osx-x64.tar.gz"
      sha256 "b5c8f9e923dc606d9474e018ea0f2554ee6be85b842512adfabe5e14efa91d39"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.1/direct-runner-3.172.1-linux-arm64.tar.gz"
      sha256 "2ee628a04977d879a5de5e0e64b4f0174f94028731188478f0e7883b130a31dc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.172.1/direct-runner-3.172.1-linux-x64.tar.gz"
      sha256 "a606e68818e42c9c0fca32a7c640c0d33574ec219038965260fe692cd38f9d63"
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
