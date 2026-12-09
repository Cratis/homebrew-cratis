class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.184.14"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.14/direct-runner-3.184.14-osx-arm64.tar.gz"
      sha256 "20fd147c22eb4fda49299925064f017c8d77fc2a8a44441033c6df8124c91731"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.14/direct-runner-3.184.14-osx-x64.tar.gz"
      sha256 "653a375651531f9df2b07fd146cddc3d559d08e3cb8500f7c0aeeb3283f3c4d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.14/direct-runner-3.184.14-linux-arm64.tar.gz"
      sha256 "06f1a8bb089c60c658b691a9342c06284c8232780958c307bc78f11e3736a6b2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.184.14/direct-runner-3.184.14-linux-x64.tar.gz"
      sha256 "699d3d7cf544af17f6757ea6af8f00fb18185b115398eaf561b706e542b68f67"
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
