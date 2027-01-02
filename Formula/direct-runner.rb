class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.309.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.309.0/direct-runner-3.309.0-osx-arm64.tar.gz"
      sha256 "b51ea320ecdd9ad69d69135e5d0e76ae59eed5bbf4c82d9f5290ba87b9ab1675"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.309.0/direct-runner-3.309.0-osx-x64.tar.gz"
      sha256 "32328b8375bcb3ea930d1553354fe63e2a1c67f4d20d3b51b2fb0ca603be7277"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.309.0/direct-runner-3.309.0-linux-arm64.tar.gz"
      sha256 "79fdcd84fff0e41d9587a80e9347d7c76668901e50ca1091e4d91beb63286b77"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.309.0/direct-runner-3.309.0-linux-x64.tar.gz"
      sha256 "55d8d61f4bcebebde54f8a508f0ba867462aaeea04735081d4b93e4f41f5504a"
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
