class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.171.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.171.0/direct-runner-3.171.0-osx-arm64.tar.gz"
      sha256 "196ebe4a009a005d87f11764451be268af4684ffaa19630ed5ba828495372fb0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.171.0/direct-runner-3.171.0-osx-x64.tar.gz"
      sha256 "6ab9adf0402ca82b5d1144026451197b781626977d744389c1049c3050fe3408"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.171.0/direct-runner-3.171.0-linux-arm64.tar.gz"
      sha256 "a5b41e2b4f232db922d0f483f7e34fa6a77adc168af9382e51673192a6eb05c2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.171.0/direct-runner-3.171.0-linux-x64.tar.gz"
      sha256 "05292140c3699058343aec32b3eb79488a827a136e103c357a5343012053c30a"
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
