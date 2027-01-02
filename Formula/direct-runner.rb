class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.308.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.2/direct-runner-3.308.2-osx-arm64.tar.gz"
      sha256 "94a23f08eecd007c07e61d60ed9ed0354e5c3d30e42e7f04a65c37c7abdab93b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.2/direct-runner-3.308.2-osx-x64.tar.gz"
      sha256 "64dbfd6b833a40ea35beef086c9f8d711b3945e9f738ec5860c99389928afe3b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.2/direct-runner-3.308.2-linux-arm64.tar.gz"
      sha256 "d8597aa46c802fdb594ef7128343c5c932574813406d6022e37f94d8f225a478"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.2/direct-runner-3.308.2-linux-x64.tar.gz"
      sha256 "3155a680e7918a3dd5997c2fc0d55e34cca7c8e1a40a78cb34cb36a39443da3f"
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
