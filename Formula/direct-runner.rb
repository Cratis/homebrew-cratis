class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.294.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.0/direct-runner-3.294.0-osx-arm64.tar.gz"
      sha256 "70c867a258b419c23c046e5a5eafcc6b0421276c02e48967e31e9bdd1f16264c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.0/direct-runner-3.294.0-osx-x64.tar.gz"
      sha256 "78bf3c26e513ce8052ad1fa5f28144fd43c9622020f36244732d3faf779eb448"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.0/direct-runner-3.294.0-linux-arm64.tar.gz"
      sha256 "ffac6b6f9e94207e2506a38dc148409cf146b72aba64abf67e1087e08eab125d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.294.0/direct-runner-3.294.0-linux-x64.tar.gz"
      sha256 "f940f744d2556707d4504f94cc3848fc3326ea7be504a2f98a1b4c2facdb296d"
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
