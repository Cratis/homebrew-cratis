class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.225.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.225.0/direct-runner-3.225.0-osx-arm64.tar.gz"
      sha256 "f6d5892f72ba4dbf9d927eaefb0f32c8576069c7a4c9f1ba3190620314ca2f3e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.225.0/direct-runner-3.225.0-osx-x64.tar.gz"
      sha256 "5ef2b7a80b2c11a2ff80e934a441c85c7197423c4bf3c8cebe415f89eecb343b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.225.0/direct-runner-3.225.0-linux-arm64.tar.gz"
      sha256 "110704089bc81ab7266344dfc0936ee0c5777acf4adb82d8fd8c6ce320c20f00"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.225.0/direct-runner-3.225.0-linux-x64.tar.gz"
      sha256 "4686f5c16e7d48f79c0f063558e7e1f89c9c6e52c8b099c5c5a76b8bef7b0c76"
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
