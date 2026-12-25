class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.263.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.1/direct-runner-3.263.1-osx-arm64.tar.gz"
      sha256 "86b180f442e83552f056aa2626e2591b589cb6f277d41b3669f26be015df95d8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.1/direct-runner-3.263.1-osx-x64.tar.gz"
      sha256 "0d98a4f67ce42253cdbbf6b0dd13a3f018abf9a8ab2d9185e07916ca7f3cadc4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.1/direct-runner-3.263.1-linux-arm64.tar.gz"
      sha256 "7306ce612aef5b9eb7d96f735cfaaea50a1b0703252b73d726fc1f55ddd81f1e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.263.1/direct-runner-3.263.1-linux-x64.tar.gz"
      sha256 "df175d1b594acb56471abe576cd70bedbd8f46e334f4b430f862861331222695"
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
