class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.8"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.8/direct-runner-3.167.8-osx-arm64.tar.gz"
      sha256 "7efe23c094a4912a5870b6d328fe9b12f0114bdc56be976735653493e93fcf45"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.8/direct-runner-3.167.8-osx-x64.tar.gz"
      sha256 "84c6a0476826b20dccb0d895a0b9021e920799f792ab3770763904b6966453b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.8/direct-runner-3.167.8-linux-arm64.tar.gz"
      sha256 "3ebc6a9426dba4bf2da72f871801961e85b613a803f32a75537dcdb7ea3a4e4a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.8/direct-runner-3.167.8-linux-x64.tar.gz"
      sha256 "951916cc39048d58c781857e41ec040a41d4d70578a219c71e4c1f9b5fed33f5"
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
