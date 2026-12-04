class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.170.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.1/direct-runner-3.170.1-osx-arm64.tar.gz"
      sha256 "813aa948e5eb2367d4b659c7da4020206a39c1f45bcacf87fb1507f177577fa4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.1/direct-runner-3.170.1-osx-x64.tar.gz"
      sha256 "fb8ac24dbb96cac56202eae04bc4a3666f1cc7a644f43296d86bca1a7cefbadf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.1/direct-runner-3.170.1-linux-arm64.tar.gz"
      sha256 "1c1d6195dfea6dc1b74ea8e92d801a895980a90c63178234273fa3d66dc2044b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.170.1/direct-runner-3.170.1-linux-x64.tar.gz"
      sha256 "006a869810bd1fdd1846ee4ef35c6e75f4b7a94d801c038cf8d9e869096b1510"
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
