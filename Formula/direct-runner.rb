class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.5/direct-runner-3.185.5-osx-arm64.tar.gz"
      sha256 "78fbda1fe7223c2d682dd05eafc9f37ef959ef2e7b4f6e5bc995ce7186a00800"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.5/direct-runner-3.185.5-osx-x64.tar.gz"
      sha256 "58f701572ca71a29b2a60e21dba7016375be826a3d98357e6e03aa394256bc49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.5/direct-runner-3.185.5-linux-arm64.tar.gz"
      sha256 "e4aa8daba7e7861222af3014440407819cf7d015178b0dfd9060dec3c4eb0c8e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.5/direct-runner-3.185.5-linux-x64.tar.gz"
      sha256 "e8037f920d0e125a3cd61ce837ef55f8b7118ba76f11239d8b2697a4a29593a3"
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
