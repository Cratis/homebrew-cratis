class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.192.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.5/direct-runner-3.192.5-osx-arm64.tar.gz"
      sha256 "6f130f57c150e5db38618b39ce28174327fb70c2bb5e7c2cf6a59c62ebb3a00a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.5/direct-runner-3.192.5-osx-x64.tar.gz"
      sha256 "09f25ea104c642d8cd97ec7d45617294abbc1380c23816bb3dfd3abb9c4d9e46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.5/direct-runner-3.192.5-linux-arm64.tar.gz"
      sha256 "078c43bfadb650e9f596c083fd86e5993f41430c17fbbbed6bd3cf770ffb5c76"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.192.5/direct-runner-3.192.5-linux-x64.tar.gz"
      sha256 "bc5516821916b2a02261165e46ac21aae6f39893aba6de58c19b2dc7f5181719"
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
