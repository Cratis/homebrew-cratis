class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.156.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.2/direct-runner-3.156.2-osx-arm64.tar.gz"
      sha256 "16a0de5b1ece869601054b1a4ec1c46f3cee7c93973fee9cfea7bd0fdf380750"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.2/direct-runner-3.156.2-osx-x64.tar.gz"
      sha256 "4db0ef61b4912fdb30db44bb53e85b5445560d3dc38384f5c874d5a6e9931b8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.2/direct-runner-3.156.2-linux-arm64.tar.gz"
      sha256 "1fdefaa08e4ab3444a5598ecbf9242496ce341be2b225ec2c4e635a396bacc14"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.156.2/direct-runner-3.156.2-linux-x64.tar.gz"
      sha256 "d6faa70de40eb66b5a18ada6b5a057a4563c0e8d878a1cb1f5b47ba9af86ac58"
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
