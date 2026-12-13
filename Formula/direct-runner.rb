class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.201.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.201.0/direct-runner-3.201.0-osx-arm64.tar.gz"
      sha256 "7c57874c8d995211330f3a742d56182fdbcd49e53dba61b81d718e4ba8f681e5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.201.0/direct-runner-3.201.0-osx-x64.tar.gz"
      sha256 "0f5012ebdec423a3302d9736f60849e00726eddef47bf0a8d42b77e89a15cb6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.201.0/direct-runner-3.201.0-linux-arm64.tar.gz"
      sha256 "f01574a1152d93dbeac0b00c0bb8b434617af93107c415cc31852623ce73229b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.201.0/direct-runner-3.201.0-linux-x64.tar.gz"
      sha256 "304c7ba94ecb4e3fe34593aa2b775adeadf56f89aa94cfd7a01a3aab21080302"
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
