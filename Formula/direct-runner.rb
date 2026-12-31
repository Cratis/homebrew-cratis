class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.295.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.0/direct-runner-3.295.0-osx-arm64.tar.gz"
      sha256 "6a3b05fbe050d26d3e9a581c1e81da383b43eef00fae9381bf2a5af5a463a7a6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.0/direct-runner-3.295.0-osx-x64.tar.gz"
      sha256 "58946557c7cc2fb7074120360085649e6a055843c0e122c9dfc442e5217fd6a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.0/direct-runner-3.295.0-linux-arm64.tar.gz"
      sha256 "89e8267a7d85947784b6e42bb0b90fb7c9f18dffb09fd09140f4a64db6d02a51"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.295.0/direct-runner-3.295.0-linux-x64.tar.gz"
      sha256 "6aa907bd1536f095eee216c9fd1abcd9bac4ea9be21e46d4345ed7b4ed11664b"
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
