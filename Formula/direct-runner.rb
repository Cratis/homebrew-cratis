class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.259.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.259.0/direct-runner-3.259.0-osx-arm64.tar.gz"
      sha256 "10b3afcdb3c86a77aed8bb653171f6ba7da8ef6594ae0230840250ddd138c365"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.259.0/direct-runner-3.259.0-osx-x64.tar.gz"
      sha256 "c7f5b9d806c3e782eec06d9dbc083df27ed3a6f7ea88142824549feb80f6acae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.259.0/direct-runner-3.259.0-linux-arm64.tar.gz"
      sha256 "ade5ee5fb6f6f01fca088986e1f3f59bc3692c73b8aae40993d5c532b410d2c7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.259.0/direct-runner-3.259.0-linux-x64.tar.gz"
      sha256 "175cf1471d2d7da9e7e2a08f65ea45ee3124a57602f1566632026ba3ce9e04fe"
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
