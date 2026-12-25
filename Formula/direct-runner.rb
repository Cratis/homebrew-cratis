class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.264.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.0/direct-runner-3.264.0-osx-arm64.tar.gz"
      sha256 "042e9c3282e1198dad16b107390b5d778963e09988a47d971b9b9bef67b6eb62"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.0/direct-runner-3.264.0-osx-x64.tar.gz"
      sha256 "19849700c1246be4fcaffc27ffae08a80dc3080aa84656ac86f1e7b9c88bf568"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.0/direct-runner-3.264.0-linux-arm64.tar.gz"
      sha256 "de4c31e770c6f3246109b4d84baef5301668083e417fd82f287233760c234cf4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.264.0/direct-runner-3.264.0-linux-x64.tar.gz"
      sha256 "79ff613bd85ee71d6847e21f22a394c46211ef8341ae18709c3e1b2d65163563"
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
