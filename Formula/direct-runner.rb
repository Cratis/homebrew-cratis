class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.258.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.0/direct-runner-3.258.0-osx-arm64.tar.gz"
      sha256 "b317a4aad7830a2a929c00a83e5607a5403542d4c121711fa56189b52acf55b7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.0/direct-runner-3.258.0-osx-x64.tar.gz"
      sha256 "37cde26a00113f428f4a2f116417f527351f5f06bc8d2a9ba058c066c61ef567"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.0/direct-runner-3.258.0-linux-arm64.tar.gz"
      sha256 "098834b3ee210ec6828ab2a344453bf198915fade393d2432a5e1a29e7fc3cb0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.0/direct-runner-3.258.0-linux-x64.tar.gz"
      sha256 "297e945c2eaba84a4bbb337d98345d4ee1290a8a37ee59b226129f2ae80608f9"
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
