class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.161.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.4/direct-runner-3.161.4-osx-arm64.tar.gz"
      sha256 "b6a9197581d7eebfb20797a7a2096bdc9354c6952563b63531975989f6d87059"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.4/direct-runner-3.161.4-osx-x64.tar.gz"
      sha256 "44c8149184db79bead85f6480f8568963b4724e8af21b3d944246110ffce816d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.4/direct-runner-3.161.4-linux-arm64.tar.gz"
      sha256 "952d662ad00bc782eac71944b42ccc3f2b55673c5f5f5eb7d85759573f328787"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.161.4/direct-runner-3.161.4-linux-x64.tar.gz"
      sha256 "c42b1a657ba951559fa4637d1ca425fc53198af92d4009b7f29da03b09fcf8de"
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
