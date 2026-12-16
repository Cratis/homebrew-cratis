class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.233.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.233.0/direct-runner-3.233.0-osx-arm64.tar.gz"
      sha256 "3d34e7c49b6dc5e19eee963bd4ceff4efd6211294b5a988f279671f3900041ae"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.233.0/direct-runner-3.233.0-osx-x64.tar.gz"
      sha256 "78b2202c7439a120dabd30a738132b15f68f8bb6b6c43ee72299a37ac8429e6c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.233.0/direct-runner-3.233.0-linux-arm64.tar.gz"
      sha256 "81569bc058a42d354dd29f8825f79bc907c0c1eab59018e8fde37c13bc87a31f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.233.0/direct-runner-3.233.0-linux-x64.tar.gz"
      sha256 "64f1bf8229baa842ee295660b9e8a469eb81d44985c3eb93828b282815defd9b"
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
