class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.4/direct-runner-3.242.4-osx-arm64.tar.gz"
      sha256 "194354f60b217d80082c514ccec3fe1a129ae58fc7fa2fb89e942d7bd83d90f7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.4/direct-runner-3.242.4-osx-x64.tar.gz"
      sha256 "faf26180512b783bcadf235f028d3b2cef47e3084a11c9d4ca2af66c55c8eed6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.4/direct-runner-3.242.4-linux-arm64.tar.gz"
      sha256 "7f3ff9de77adb92e7e6070dc6535899a9a3324065e3d4fd0fea50947d7d9d417"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.4/direct-runner-3.242.4-linux-x64.tar.gz"
      sha256 "37157874f6b1f2a902eed3bb31dcb5d98136c3aac2318179ad492da49ea91a3c"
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
