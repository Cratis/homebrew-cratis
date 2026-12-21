class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.247.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.0/direct-runner-3.247.0-osx-arm64.tar.gz"
      sha256 "4bb34373aa7d6489521ff5c5382307a149e4eef60dc1616c28f0080eb4145a3c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.0/direct-runner-3.247.0-osx-x64.tar.gz"
      sha256 "f8a70061dd451bf76fd634d2dea498aa67536660c93af2d7e47c219fd506eb8c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.0/direct-runner-3.247.0-linux-arm64.tar.gz"
      sha256 "e5d1b7f7f6afb8ee9e2b385a66056d132bb2195bd09b3d7c6092c2b6a52e2368"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.247.0/direct-runner-3.247.0-linux-x64.tar.gz"
      sha256 "cb3ee375fdf180cb06703eaeb8682f972e6ca2abc75bc7a3e797f6f81a4d52cd"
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
