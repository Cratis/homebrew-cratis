class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.166.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.2/direct-runner-3.166.2-osx-arm64.tar.gz"
      sha256 "19d4cb5aef6cfa8b743ed7a411fe1880b40029c6887153c57a78e59534652e5f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.2/direct-runner-3.166.2-osx-x64.tar.gz"
      sha256 "9c3a6daf8e6d8b86e58b4aac3c60e2b7c07fd7f9da0ac9eb2305921a2a202976"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.2/direct-runner-3.166.2-linux-arm64.tar.gz"
      sha256 "b2711971cb156c13f10740ceae1db93751edd0e8f65b614cc62f05a757d7eec6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.2/direct-runner-3.166.2-linux-x64.tar.gz"
      sha256 "55cfbdab48a442fcd13817f11f5acfd692eef350dddcf3c958833711aca959e0"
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
