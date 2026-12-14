class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.221.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.221.0/direct-runner-3.221.0-osx-arm64.tar.gz"
      sha256 "d38fdec65d4537425cd94551afc88cddd67e2824356607e2ec76128a666db31d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.221.0/direct-runner-3.221.0-osx-x64.tar.gz"
      sha256 "feb3e27b1ca4bab8ac0899aa445825da98be8ca35850cf6c3da8e54f77e0ad1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.221.0/direct-runner-3.221.0-linux-arm64.tar.gz"
      sha256 "a66604112eb1bdde78727e3a107bbf1410d71cf26e43eff23453f2da0e213e48"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.221.0/direct-runner-3.221.0-linux-x64.tar.gz"
      sha256 "1ce8915a239a281b19368d8ee47dbc3538f7f2d09a0a407b0d90bd16b1692d57"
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
