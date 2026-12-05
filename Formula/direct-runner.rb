class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.177.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.177.1/direct-runner-3.177.1-osx-arm64.tar.gz"
      sha256 "46d8e95b75e383c719212f1d47642966f47c52cfff3a8d909c74e589cfa943aa"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.177.1/direct-runner-3.177.1-osx-x64.tar.gz"
      sha256 "72eb4dca342bc9ba08f703d492644ef2c343ae46eca1c8c2e9609762dfeef7aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.177.1/direct-runner-3.177.1-linux-arm64.tar.gz"
      sha256 "1adc8eadafff96ec1d6a564232dfc094d44fcb832c15e924361de3f3a32c01d6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.177.1/direct-runner-3.177.1-linux-x64.tar.gz"
      sha256 "f436256117c902fe43135c7cf12cb58c6c7da69ad1b210dd5a29b48e4ca69094"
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
