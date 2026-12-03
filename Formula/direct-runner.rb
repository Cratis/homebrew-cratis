class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.3/direct-runner-3.167.3-osx-arm64.tar.gz"
      sha256 "56620aac5e4bed9e2f95d9dbbf7dbe5281fa10da1bcecb14c343ab3ce1b1a9de"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.3/direct-runner-3.167.3-osx-x64.tar.gz"
      sha256 "770fd829de717152bc8a8b8fdd2bfba042ef43e87b9169922e72dc740fc7bf10"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.3/direct-runner-3.167.3-linux-arm64.tar.gz"
      sha256 "d2187717140915a174ece57051eb43e1eafb9febc06f53d7fa511460b94b3910"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.3/direct-runner-3.167.3-linux-x64.tar.gz"
      sha256 "1ae068ce541f3bbda0545086c923ce9f36cfd2d4ea8e53cfce305c2b4c347b59"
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
