class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.8"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.8/direct-runner-3.243.8-osx-arm64.tar.gz"
      sha256 "7d1805df0cc0a97b1c56374024bea9203a3a54f4bb2cd1d9d09a1ac88d33bc9f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.8/direct-runner-3.243.8-osx-x64.tar.gz"
      sha256 "806dfc8bd1c64b70288397d222ae0485f47b911a6953ea312216444151ae902a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.8/direct-runner-3.243.8-linux-arm64.tar.gz"
      sha256 "061970868370f61f5d34fce87e7a5a8fec42dce3233f789fdb455de60f686b2a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.8/direct-runner-3.243.8-linux-x64.tar.gz"
      sha256 "7548f8e750d5d24b5093d643b403114d76c63ded4058ffe93ea4245fe99a272d"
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
