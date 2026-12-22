class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.255.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.255.0/direct-runner-3.255.0-osx-arm64.tar.gz"
      sha256 "fbc00c7d9529fbdc4418fa5a8cc6c92f1c707659934e047e9ab9ed7368966a8b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.255.0/direct-runner-3.255.0-osx-x64.tar.gz"
      sha256 "c6878b49657bb7773ff9647d981fb266f71b100d87e6fea08206096023121cde"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.255.0/direct-runner-3.255.0-linux-arm64.tar.gz"
      sha256 "5da4ca4eeaa9774762c18d580d9d1f89e614b3db312d86c0e0b3fb7d8609dc10"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.255.0/direct-runner-3.255.0-linux-x64.tar.gz"
      sha256 "b6889f481f2b5e28f00524fef39b3df9948ef5f38a522e04a5d8f3730d0cbc4e"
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
