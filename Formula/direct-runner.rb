class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.236.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.236.0/direct-runner-3.236.0-osx-arm64.tar.gz"
      sha256 "83c9b1c2835db6b8b69036feb483c4e8a95e83ba9f4fb6f637dda7269798e558"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.236.0/direct-runner-3.236.0-osx-x64.tar.gz"
      sha256 "7945e4fd81d903c81aa69a578e91f58cb69eb3aa51c57487b10cfc93e0cba702"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.236.0/direct-runner-3.236.0-linux-arm64.tar.gz"
      sha256 "6522629d7d8ff68ab8f88aa3a51390331afde83c66de28c6db02c1ef52fccb2c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.236.0/direct-runner-3.236.0-linux-x64.tar.gz"
      sha256 "94cacb73eae5b923ddbaeb8a6c54dbe9c699c4a761ecba8b669bdf863ddc0e45"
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
