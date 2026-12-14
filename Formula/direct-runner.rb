class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.223.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.3/direct-runner-3.223.3-osx-arm64.tar.gz"
      sha256 "5848cd67bbadf4799f8ae3ad668439d52fe08b5e94e542de22c1ec2575455097"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.3/direct-runner-3.223.3-osx-x64.tar.gz"
      sha256 "71c4ea65a59090db91ea987d7943284bbbd2943ca7a83f6ba294169c2a79b8b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.3/direct-runner-3.223.3-linux-arm64.tar.gz"
      sha256 "f5cb8424382eeb4ee9fa0d8b39e1d5ab9e5ef756e8dc4f4725dc58ee8b22c850"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.3/direct-runner-3.223.3-linux-x64.tar.gz"
      sha256 "5a882b67a8e0fc6135bf238b452e58dcc56d2135a045a63e9c149b60904a9232"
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
