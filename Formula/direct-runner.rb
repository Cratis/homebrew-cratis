class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.267.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.267.0/direct-runner-3.267.0-osx-arm64.tar.gz"
      sha256 "9257752efdde95eddf720f09f0f6a3d93c211d82a301bfbd544d169fb633046e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.267.0/direct-runner-3.267.0-osx-x64.tar.gz"
      sha256 "517ecf5fe21f7c266476eee0af9fca55f3fdbf2ccc4e4f902d45da7cd7c7694a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.267.0/direct-runner-3.267.0-linux-arm64.tar.gz"
      sha256 "21aefaaa0d86e6fccf9051dbf33626267e68591c1afcebbe9ae2b0af7acfd577"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.267.0/direct-runner-3.267.0-linux-x64.tar.gz"
      sha256 "95bddd4340eb7718ef5ee1a37c14dfef1b8c7a3283f1767240ce975c4a05eb77"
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
