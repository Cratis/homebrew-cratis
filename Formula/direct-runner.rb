class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.278.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.278.0/direct-runner-3.278.0-osx-arm64.tar.gz"
      sha256 "6702ac577ac3fa7ba2d21690ca830b4ae1584d06f30ddbf025a1339cb8efd79c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.278.0/direct-runner-3.278.0-osx-x64.tar.gz"
      sha256 "438be7544e97057ebff35c206d7be68c89578657da28ac1bb385d7dc1795751b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.278.0/direct-runner-3.278.0-linux-arm64.tar.gz"
      sha256 "a11a30c3604fd261212193862a5dd4763dc3527b7d9f114119e416a14788ce09"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.278.0/direct-runner-3.278.0-linux-x64.tar.gz"
      sha256 "be864c3ecdeb2d1eea32623d912c960695c6af85b1d0d5a390c73af19ac2830a"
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
