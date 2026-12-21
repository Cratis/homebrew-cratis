class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.245.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.245.0/direct-runner-3.245.0-osx-arm64.tar.gz"
      sha256 "b3733a5826d9f895b8460c8189ef3bfbaabea34b56187795c1fea14e7dc7ab2f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.245.0/direct-runner-3.245.0-osx-x64.tar.gz"
      sha256 "c58f839055f904d931abd49667198884db192f0ce4bf9ef2a1340f45e486c1db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.245.0/direct-runner-3.245.0-linux-arm64.tar.gz"
      sha256 "9cc7cb1722230ee91d666573bd550afe572549eab6ab21342844024518ba39b6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.245.0/direct-runner-3.245.0-linux-x64.tar.gz"
      sha256 "4c237b7b6c59451333a419c1b346e0cef2fb189818a355ecc5c0b13d62f11fbe"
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
