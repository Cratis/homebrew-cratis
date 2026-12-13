class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.211.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.2/direct-runner-3.211.2-osx-arm64.tar.gz"
      sha256 "28c90f16b559def6c42d49ec3bd4153daf17b005e57aa0a9c5d5747e1868375a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.2/direct-runner-3.211.2-osx-x64.tar.gz"
      sha256 "f3083e7002b8ee0a2c55e8aebd5ccc5691d0cd4c40940a66d663d869e197505a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.2/direct-runner-3.211.2-linux-arm64.tar.gz"
      sha256 "683283d0fe5023c28136d479c000ef5573652405eab8da0213bd5f8a810f8065"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.211.2/direct-runner-3.211.2-linux-x64.tar.gz"
      sha256 "489101040de54161968403f45ba5e8fabd8756e790aad24f0e9eb42f6b088866"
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
