class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.292.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.0/direct-runner-3.292.0-osx-arm64.tar.gz"
      sha256 "726569b3c120716648219ba0d8b60629143943086905cfc5500e047f3770bd7c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.0/direct-runner-3.292.0-osx-x64.tar.gz"
      sha256 "0d5f411fc057fcadd63598b5717fa4c2eda8d44bfa3ac72caa3253087de22820"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.0/direct-runner-3.292.0-linux-arm64.tar.gz"
      sha256 "00e343e5f1bf215f3dad93b158b68e6b888343927dfb1123b2826fa07edb2375"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.0/direct-runner-3.292.0-linux-x64.tar.gz"
      sha256 "414f7c5f80b40d5c95304eeb90c675e93795809dd0c14c9642de8cd422514a9e"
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
