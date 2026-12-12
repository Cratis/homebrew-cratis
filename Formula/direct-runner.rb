class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.192.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.3/direct-runner-3.192.3-osx-arm64.tar.gz"
      sha256 "cbf144809feda8b0f120a1e14c1bd84aa1395300ddc0b465771a519d14fccc75"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.3/direct-runner-3.192.3-osx-x64.tar.gz"
      sha256 "cf67c633df30a4f06b043ba6f95166fe1fa20a66c68b90c4e399465f10355c08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.3/direct-runner-3.192.3-linux-arm64.tar.gz"
      sha256 "61718639677f4cfbe6bb30108057d73af4b9a1e821a8fad8059fc4453b8143dc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.3/direct-runner-3.192.3-linux-x64.tar.gz"
      sha256 "1e32230eedaee87c76bc905d9e8bb21ec0a53607620b97edd8a6e23b9aa14e18"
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
