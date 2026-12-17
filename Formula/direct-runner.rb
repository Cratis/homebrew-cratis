class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.237.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.237.0/direct-runner-3.237.0-osx-arm64.tar.gz"
      sha256 "9e6c8c29a92e3ae65b94ba08b7011befa76a27ca1bdb18e6d15399d19f269f5f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.237.0/direct-runner-3.237.0-osx-x64.tar.gz"
      sha256 "fd720a04f080f8ae6c2515ce61f347ff96e0bb86618359547049da097a3c7f0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.237.0/direct-runner-3.237.0-linux-arm64.tar.gz"
      sha256 "4b45a5ce54a4af7dd8a0dc9f8f8180a73fc578dd32dbc10ee2388ef12930215f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.237.0/direct-runner-3.237.0-linux-x64.tar.gz"
      sha256 "a36c39108ff24d08d9cb721a5b7f65499d146173f673f080c5783a1972fadf41"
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
