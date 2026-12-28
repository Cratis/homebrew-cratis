class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.283.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.2/direct-runner-3.283.2-osx-arm64.tar.gz"
      sha256 "3413c9efa4ed5065377556129a92b04c8a3f3d6379d7da4ec2b5b0b8cba36a4a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.2/direct-runner-3.283.2-osx-x64.tar.gz"
      sha256 "9b33e20f79cbc937d2d03dd2a838b03e134126f543de707be7079c1e981f214f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.2/direct-runner-3.283.2-linux-arm64.tar.gz"
      sha256 "e8bffec88f1403051a31601bf26db1d72fbe86edae1e5ecf1307f5212568a5c2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.2/direct-runner-3.283.2-linux-x64.tar.gz"
      sha256 "023828f5efb19cf716e8fc846b2cfd5985a8bb66bffe4f31b3ae7ca3394a9d38"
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
