class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.162.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.2/direct-runner-3.162.2-osx-arm64.tar.gz"
      sha256 "e67453a65a22432823eb23d5fb420aa2a6c34dc5e647c6a792b8b9c2824696f1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.2/direct-runner-3.162.2-osx-x64.tar.gz"
      sha256 "aa1ea066fb6d39611377b2a81878007231d35bb1e47e93e9883a83e7384df462"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.2/direct-runner-3.162.2-linux-arm64.tar.gz"
      sha256 "3d10b28a60f304895e63ab9b0325d7aabdc2b0c3e1b0b4cdacda234a388b1eeb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.2/direct-runner-3.162.2-linux-x64.tar.gz"
      sha256 "832df5210ac913dc1475cdc9fa8bc2f58329466f84d32d5ece9cf66e5f80b363"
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
