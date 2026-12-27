class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.3/direct-runner-3.280.3-osx-arm64.tar.gz"
      sha256 "6c0b37da4bb53d8906257bb24986ab654d7b75a0bc06d0f956d501e7e0371f1e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.3/direct-runner-3.280.3-osx-x64.tar.gz"
      sha256 "9137eac956d4d41091727476c1fd70e1446a5978ed6f82e38b7e416f204045e4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.3/direct-runner-3.280.3-linux-arm64.tar.gz"
      sha256 "1c95898c9c09fe75b40259c0c7dd17414161a8923d3959d77c14831a504c16a6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.3/direct-runner-3.280.3-linux-x64.tar.gz"
      sha256 "1759c47fb536a46ac64a8a5b727cd0658e58080e369b830bd0e56a978645f87f"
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
