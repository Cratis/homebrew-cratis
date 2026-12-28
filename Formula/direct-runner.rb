class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.283.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.0/direct-runner-3.283.0-osx-arm64.tar.gz"
      sha256 "2ec3840889996721d3f3735ed254975ab1db70e5c4a36fc3679579f3e65577e6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.0/direct-runner-3.283.0-osx-x64.tar.gz"
      sha256 "ed19c17ee96a124da08b263b3901eb3b863f2b375acca501858201fb3806ec8e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.0/direct-runner-3.283.0-linux-arm64.tar.gz"
      sha256 "e4aec7e3c69af4df36bb995b4876a28c20a3afa03c891d1d0d433e31e81af604"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.0/direct-runner-3.283.0-linux-x64.tar.gz"
      sha256 "ede5077716788946903a168452836963324d7f1848f71158f582c6b432aab980"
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
