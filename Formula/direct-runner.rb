class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.188.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.188.0/direct-runner-3.188.0-osx-arm64.tar.gz"
      sha256 "e12c613479a3c441371db8b5f0cbfc8075c5ac4e64aee47024fad09de25cf47e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.188.0/direct-runner-3.188.0-osx-x64.tar.gz"
      sha256 "a792de5a250d961acac66924494ac683ba120d18ecf7905df4f316dbb17b7fad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.188.0/direct-runner-3.188.0-linux-arm64.tar.gz"
      sha256 "a89719e770b5f8694bfa031d8c4128031cefda00a7013c644d8bfb19e975f0bd"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.188.0/direct-runner-3.188.0-linux-x64.tar.gz"
      sha256 "24d58de939afb70f4f808d1c042919b6bbb7223a238f0635d0d23feea5a38d20"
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
