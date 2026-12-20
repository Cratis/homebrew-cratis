class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.4/direct-runner-3.243.4-osx-arm64.tar.gz"
      sha256 "116a6ccda141fc2295fbb1dc563146520e23e015a3f5783bcdb32849961a9e88"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.4/direct-runner-3.243.4-osx-x64.tar.gz"
      sha256 "088fc2ae150d9dcc0244dd830e5a196a43f72c17c06a7ee50f6217c81e57bf3b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.4/direct-runner-3.243.4-linux-arm64.tar.gz"
      sha256 "1dbaf5423727ba13d6b7593258679278d01f4f50ee858eb570bf869454417db4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.4/direct-runner-3.243.4-linux-x64.tar.gz"
      sha256 "e982280fd370b76cd0ea95e3c2a9cf47467face19e592467ad341e82b9920d74"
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
