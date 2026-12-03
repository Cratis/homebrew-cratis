class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.6/direct-runner-3.167.6-osx-arm64.tar.gz"
      sha256 "d985d9e778b67be0f0b682c80179ecaced3e59b85e0c158e0eeca769194b3817"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.6/direct-runner-3.167.6-osx-x64.tar.gz"
      sha256 "86ec21e1b37b4ac0f360264273f592174c8ba8e7ac2bd0703430e4889f754b5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.6/direct-runner-3.167.6-linux-arm64.tar.gz"
      sha256 "b8b3cb7e61bb21d62fd3f69d1462dfbbda8f76be7b07657b4ec18d74bba8369b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.6/direct-runner-3.167.6-linux-x64.tar.gz"
      sha256 "0c7689a9de5c46be6107349dd547a9de2b83aeedf1f5d3c9be09ce54029fb66c"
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
