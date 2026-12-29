class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.285.9"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.9/direct-runner-3.285.9-osx-arm64.tar.gz"
      sha256 "9b4588e7d65d6b304cd81b6cc1b8ada0c3cb07cffa66099ff12c584170540093"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.9/direct-runner-3.285.9-osx-x64.tar.gz"
      sha256 "8e1287d07838283422c253add58e93a16637e0af420b231956c64b85df84db42"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.9/direct-runner-3.285.9-linux-arm64.tar.gz"
      sha256 "cfec091b06270515e8911f4c444cce492a9a1661f8ca604f7e34d6d4ca8192a3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.9/direct-runner-3.285.9-linux-x64.tar.gz"
      sha256 "c5ffbc827ab936d423769a4abbe3823753fd6a4c0e1c1818e685e8eeec7571f8"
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
