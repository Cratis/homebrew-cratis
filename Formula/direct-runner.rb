class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.310.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.310.0/direct-runner-3.310.0-osx-arm64.tar.gz"
      sha256 "c12d129718ef07af4b22f2d69a92a2d8428b5bac9fe3936ba351aabaa3a30cde"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.310.0/direct-runner-3.310.0-osx-x64.tar.gz"
      sha256 "a195168011467454980edd81f2146ff7599e779cab6782ea57920418064fbd2a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.310.0/direct-runner-3.310.0-linux-arm64.tar.gz"
      sha256 "75acd1b883fa9366cfc94468c0edc66a6035fb651a1dac26da6361f458b6ac4c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.310.0/direct-runner-3.310.0-linux-x64.tar.gz"
      sha256 "772e569a79b595bcb857ec402c2c522cb2600529d8a67f2f8d8c2075dc4d1647"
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
