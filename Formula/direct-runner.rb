class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.5/direct-runner-3.280.5-osx-arm64.tar.gz"
      sha256 "8db2cf38911ced451acda518d99f280b0ff71f84f111f6c803598a043d4dcb11"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.5/direct-runner-3.280.5-osx-x64.tar.gz"
      sha256 "ddb9a2b8c28dbe6c2f5a9a6c4d365448704ff74024088e8cedaa85519fc2d4ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.5/direct-runner-3.280.5-linux-arm64.tar.gz"
      sha256 "0d9362dce9dee1680b467823bd32d7adb912b9fb1bbd660f9ce982668a55e993"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.5/direct-runner-3.280.5-linux-x64.tar.gz"
      sha256 "f1a140378faecbbd389a04676ebda8fcc17c11bda7d117f00a495c4228148ee6"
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
