class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.273.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.1/direct-runner-3.273.1-osx-arm64.tar.gz"
      sha256 "fdb5e53a1c9c77c2cc7ca664e100d122e05111126bfc7d6b9a9b686e1d2ccfdc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.1/direct-runner-3.273.1-osx-x64.tar.gz"
      sha256 "a2082cad6fbe9c8dadefb9365f9635c184a10ad7529d90119de836c6d5fdd1dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.1/direct-runner-3.273.1-linux-arm64.tar.gz"
      sha256 "a4142920f6832ca03a436984759dc6182d07102c3bf4bf30877661bfa81fb747"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.273.1/direct-runner-3.273.1-linux-x64.tar.gz"
      sha256 "a0bc5e802075603f82231c58640be65c16b396ea72f67e4d89dfa42d884e0be9"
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
