class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.166.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.1/direct-runner-3.166.1-osx-arm64.tar.gz"
      sha256 "1f73d2b4c9cc7ae6e29c8c00d0fd73b756de019f40f9196fc38d26b69bb2b39a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.1/direct-runner-3.166.1-osx-x64.tar.gz"
      sha256 "583bff3146b0541f14a6bef9fd45e3f17dff444e496b9cdff57245e2024c0c24"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.1/direct-runner-3.166.1-linux-arm64.tar.gz"
      sha256 "e83aeeb80cfb52c54edd3c68fa19a670e3f618eec3edb556256b71b97b78409c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.1/direct-runner-3.166.1-linux-x64.tar.gz"
      sha256 "a342a34d3d951e0badb922e668118cddd387d9f75be4706deebd152f114510d6"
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
