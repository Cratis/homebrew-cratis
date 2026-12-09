class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.186.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.0/direct-runner-3.186.0-osx-arm64.tar.gz"
      sha256 "9f47030ca5d5273bd182a07566fd624776bb9bd92d48f9bd5f36533723f43c53"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.0/direct-runner-3.186.0-osx-x64.tar.gz"
      sha256 "516bf41a7581bf776432dac16af2cca943b084163784b64a5e9fa9d3227866e6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.0/direct-runner-3.186.0-linux-arm64.tar.gz"
      sha256 "357fa38efb9c10a4ee4bf1a16dabc9fb7584a34a6af8fdf58e2316fba3a5f310"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.186.0/direct-runner-3.186.0-linux-x64.tar.gz"
      sha256 "a196dc855db73953568f5872b56994a4b85a7d5101b7b6176b78d59ebbebda3d"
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
