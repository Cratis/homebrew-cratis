class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.168.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.1/direct-runner-3.168.1-osx-arm64.tar.gz"
      sha256 "a0e1f771b6229b7e64743a668478aea1d8db3f7cb107cd801b79946d577f8e36"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.1/direct-runner-3.168.1-osx-x64.tar.gz"
      sha256 "5c7a79378f5e38d89c7b49e93c8c6ea0968923b2c7a1e467d8e4e2cc18b02307"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.1/direct-runner-3.168.1-linux-arm64.tar.gz"
      sha256 "c6285562960a2cd43b417b8559ebad0af9c287786ef3f3d3d201e37b4c175aca"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.168.1/direct-runner-3.168.1-linux-x64.tar.gz"
      sha256 "8b41a34ddccf1c98afecba8066f253de05199129d1d018cc709cecb49256b3fe"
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
