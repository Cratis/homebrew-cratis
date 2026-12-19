class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.13"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.13/direct-runner-3.242.13-osx-arm64.tar.gz"
      sha256 "bbc66e2c621491dd506ef7f4d62ea72c6a35266d1f3ea2dfc6818985fc8ceeea"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.13/direct-runner-3.242.13-osx-x64.tar.gz"
      sha256 "51346668c78076f85692c217a9a500d0c8d640a1b36863e40f19dba0ff90a50d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.13/direct-runner-3.242.13-linux-arm64.tar.gz"
      sha256 "3375c6c509cf92158f82ddae108de76f44a09b7b34b24c42e659374eca5a228b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.13/direct-runner-3.242.13-linux-x64.tar.gz"
      sha256 "2e76a6f6ff3da3f89bd1328bbdae11fec82e3fa40b5d7d3e79a1df9d7eca9bfc"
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
