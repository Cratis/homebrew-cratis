class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.166.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.3/direct-runner-3.166.3-osx-arm64.tar.gz"
      sha256 "454d2cfe46029484c91c53175dbfe9af660c1c17e40acd564123f9685de64a38"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.3/direct-runner-3.166.3-osx-x64.tar.gz"
      sha256 "fb1394ace2123475f6bc22948d1aeae92aa5167fe76d4416a7da46925b0935cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.3/direct-runner-3.166.3-linux-arm64.tar.gz"
      sha256 "7150b696be7c8b1c37f037d9e304aea03e9e371e1886353aa4d61629f2db88fe"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.166.3/direct-runner-3.166.3-linux-x64.tar.gz"
      sha256 "5023cc26b2962f2bcbe52b1386187ac5ca7b8cb9c0706b0a9323c9a4b62e1988"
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
