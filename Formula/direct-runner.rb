class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.308.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.0/direct-runner-3.308.0-osx-arm64.tar.gz"
      sha256 "b156354490b699dd82076a254b73a551c116eaeafca3617a09f4b65e721f32f2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.0/direct-runner-3.308.0-osx-x64.tar.gz"
      sha256 "61574a552033b5e6327f4b76781679fe59f353ffb7928e9c789c406f1459329d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.0/direct-runner-3.308.0-linux-arm64.tar.gz"
      sha256 "bdfa3ea10c3c1e2392b1046a915ba9ae382199b3c1bb3850189f7b1dfd6b6e87"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.308.0/direct-runner-3.308.0-linux-x64.tar.gz"
      sha256 "ae017eaebf160a9ab209dfe521ee21d7ced7b0ffac11fabd1d35303cf9f2ddaa"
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
