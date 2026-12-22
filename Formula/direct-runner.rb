class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.252.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.252.0/direct-runner-3.252.0-osx-arm64.tar.gz"
      sha256 "210b0d7de8bbe492835ea3e7b9853d08316ff1f5fe78c4d2b3f6af37192483b5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.252.0/direct-runner-3.252.0-osx-x64.tar.gz"
      sha256 "44f6a597d1b53096848958e28a0b21dff468256dc3cd818725279f369161433e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.252.0/direct-runner-3.252.0-linux-arm64.tar.gz"
      sha256 "af5f46202d1598e8e6ce008aca8758d84d515ef5bf6ba27c56c999dba00a4c7b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.252.0/direct-runner-3.252.0-linux-x64.tar.gz"
      sha256 "bd8c533ed76d3b1d476a4b008abf4528315e04bfa6e23d8806ba084e614a5cf3"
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
