class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.285.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.6/direct-runner-3.285.6-osx-arm64.tar.gz"
      sha256 "5c6000a8665b6bda1fd3e208a1a8adeefb52641ba24e22b955ef3e146f20f988"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.6/direct-runner-3.285.6-osx-x64.tar.gz"
      sha256 "76c973739a20dc1d0ba233db8a52d3d0c543e678c61ea1d05828676dd77f9b49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.6/direct-runner-3.285.6-linux-arm64.tar.gz"
      sha256 "1a615002abd80781aca5b51d4e3492fe9964636983da5cbb555f4d9514b5f709"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.6/direct-runner-3.285.6-linux-x64.tar.gz"
      sha256 "456329b41a333dd6e87b967b79251a71737134e779f27de301f1cb8f981add17"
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
