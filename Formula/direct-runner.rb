class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.227.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.227.0/direct-runner-3.227.0-osx-arm64.tar.gz"
      sha256 "fcb52aaa444ac136d5527368bf42ece68ee0e6e294b579c7b2d250709af7db13"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.227.0/direct-runner-3.227.0-osx-x64.tar.gz"
      sha256 "7b674bebd3659364b8ce30bbc78bf026fedbc2358127e657291222f3e25a8ffb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.227.0/direct-runner-3.227.0-linux-arm64.tar.gz"
      sha256 "f65caf78fe7915491321eeb9b4633e3c505363b60e9f8ed935b4e3cab2aa7b4e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.227.0/direct-runner-3.227.0-linux-x64.tar.gz"
      sha256 "1b13e2ac8bf2dcd82034ad89b852516b840af537b358593b63613108b15a2f0e"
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
