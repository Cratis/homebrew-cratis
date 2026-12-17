class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.238.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.0/direct-runner-3.238.0-osx-arm64.tar.gz"
      sha256 "9fc7afa4691fbf2cb9eb1a3eff3cb552c5329fc4224fb1ba2ec9b4b03fce6c31"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.0/direct-runner-3.238.0-osx-x64.tar.gz"
      sha256 "1ad8be63beb8d11aed75d8a9b43db09ed965b3d0891e13d65ce2e3c272127737"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.0/direct-runner-3.238.0-linux-arm64.tar.gz"
      sha256 "4bc0c0fcd112ce7b49e99dc0eab81bad790af55449e77e9781793f6cc9ec6e76"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.238.0/direct-runner-3.238.0-linux-x64.tar.gz"
      sha256 "2f1755052d8a2e37f2afda614aae3cdfcdedf6a485f4a2664754da44fdeff044"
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
