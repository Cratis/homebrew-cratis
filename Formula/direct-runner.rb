class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.238.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.1/direct-runner-3.238.1-osx-arm64.tar.gz"
      sha256 "bfa4b8a197a262fb7dc78134e3c4b13915f48757907671cf4e75e0cac346d310"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.1/direct-runner-3.238.1-osx-x64.tar.gz"
      sha256 "1b58e4381673b61f29a3f7d1deebeacd31317bb7924492e81be60ad0b21357e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.1/direct-runner-3.238.1-linux-arm64.tar.gz"
      sha256 "00aab5099352566472274963d343e7ee5c86a72087f09576030eb52bb6040ebc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.1/direct-runner-3.238.1-linux-x64.tar.gz"
      sha256 "ab95fee9f1960e780e32a2b4b24a62f85d7109af7e6768d55f2ac1e3c4071102"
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
