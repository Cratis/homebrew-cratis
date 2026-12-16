class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.230.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.3/direct-runner-3.230.3-osx-arm64.tar.gz"
      sha256 "977609fda70378215650807aace3faace4a668df43693617f8496b2d7aac5509"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.3/direct-runner-3.230.3-osx-x64.tar.gz"
      sha256 "4e15512191ebaba1cc7fef51bd75b906bad7e6453b2934af4b2ffe483290b60b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.3/direct-runner-3.230.3-linux-arm64.tar.gz"
      sha256 "64d4d33c3f671e82a298b73a7a24c9f74f8515ce4b682e3009f3bb297a3ac159"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.230.3/direct-runner-3.230.3-linux-x64.tar.gz"
      sha256 "77248af9d5b76ee3c8c2fd917425a170d9b71207243ace3a0afca658f05cf671"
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
