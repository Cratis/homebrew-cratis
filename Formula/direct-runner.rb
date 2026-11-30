class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.158.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.1/direct-runner-3.158.1-osx-arm64.tar.gz"
      sha256 "e1413af0d433340ff9bd5919997838f8bab380049e430b96154335ed98951cf0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.1/direct-runner-3.158.1-osx-x64.tar.gz"
      sha256 "24f280def1f65128e4c12e4225338e1d619e5af7ef6536ce41ada91d868ba2de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.1/direct-runner-3.158.1-linux-arm64.tar.gz"
      sha256 "c0277ab6f0c32d670e08fc3cc3f6a9b4b7d29c85245953f9a03f672ee2d7417d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.158.1/direct-runner-3.158.1-linux-x64.tar.gz"
      sha256 "0b34cd69aa9ee3905f14156612b7decad08a27a7ec4b782e68eb667e378602a2"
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
