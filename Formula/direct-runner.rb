class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.239.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.0/direct-runner-3.239.0-osx-arm64.tar.gz"
      sha256 "13e10b480181af7538b131c2e3e73f6bf107dbcbffa5bab8754568bbad7e6cc8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.0/direct-runner-3.239.0-osx-x64.tar.gz"
      sha256 "e9e72b8ae3b42c4e2229ac4817d0e162fb588f699b90d2062adb770267562a12"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.0/direct-runner-3.239.0-linux-arm64.tar.gz"
      sha256 "a3a74a5a5b3e58bada46c74cae3cd6cbad92fef56ddc373e8c22a21f039ee441"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.239.0/direct-runner-3.239.0-linux-x64.tar.gz"
      sha256 "f1ff66ac8c8cbcc1e0d1f99fc17add703233f10949797b756a5352cb6c5bf7e4"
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
