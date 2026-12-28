class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.285.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.0/direct-runner-3.285.0-osx-arm64.tar.gz"
      sha256 "2b7a9a91595bef046070505b42a7127ff5b798a5278a28af33f24bd0d2b76eec"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.0/direct-runner-3.285.0-osx-x64.tar.gz"
      sha256 "476aa0a38312ce33559ce2d14b0e8a6f44e4d4e42377e37b13fd3f87a07349ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.0/direct-runner-3.285.0-linux-arm64.tar.gz"
      sha256 "dc49a87fd9eb97464e98755fff18465c57a2bf8a58de3f25b0e4b8c9cb695605"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.0/direct-runner-3.285.0-linux-x64.tar.gz"
      sha256 "ef6b359824ffa61b783a8638dc391e7fc7a94a60fe3b81096ecf96de035b2238"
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
