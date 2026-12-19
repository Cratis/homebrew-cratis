class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.7/direct-runner-3.242.7-osx-arm64.tar.gz"
      sha256 "a16e406f4e8c52706b991b096646e12a651f12d2c567a9ed52895c9f8c166064"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.7/direct-runner-3.242.7-osx-x64.tar.gz"
      sha256 "c80b1e39b2917de0cad9e5c06015390637a4dc2230c1f6a4a6c46504595b3db3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.7/direct-runner-3.242.7-linux-arm64.tar.gz"
      sha256 "88eba5ddcb5de78c35ad920d26c3ff9b79beb7dd4b3ce9cb670f20110107e552"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.7/direct-runner-3.242.7-linux-x64.tar.gz"
      sha256 "98f6dbfe82f6ed8196f7adee510df123ea4128fff7a2b1ac709735635543db98"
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
