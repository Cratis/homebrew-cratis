class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.223.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.0/direct-runner-3.223.0-osx-arm64.tar.gz"
      sha256 "b103aa44c408e4598e4f97a75cf8e2ceb6d639d4e8dad02028bb4a71b12d9f37"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.0/direct-runner-3.223.0-osx-x64.tar.gz"
      sha256 "16fa00bac6745d4af09571975346c7f48153a4df0f0785f4e4fa72760954239e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.0/direct-runner-3.223.0-linux-arm64.tar.gz"
      sha256 "15a1dd3628ccb815989a55725aa0cb32979fa271d0e638f9a487c59b7fcaff8e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.223.0/direct-runner-3.223.0-linux-x64.tar.gz"
      sha256 "efe093f44693af48e170e27ce9933e69de7402ccb34dd3a1016b238efdb50e3a"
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
