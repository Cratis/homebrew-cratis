class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.179.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.3/direct-runner-3.179.3-osx-arm64.tar.gz"
      sha256 "156cbdb91860961ad1f829e91157f8b7bc2b46abbbeca4c54681096b273d328c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.3/direct-runner-3.179.3-osx-x64.tar.gz"
      sha256 "ce44c08dbe6a1c2706c3ce6f212d915ac49495455bca398e5eafccde1979d33a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.3/direct-runner-3.179.3-linux-arm64.tar.gz"
      sha256 "4e0c6a34354ec3e76c8e0b80be8b964c724b250e7308cede5b62635f13a40d6d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.179.3/direct-runner-3.179.3-linux-x64.tar.gz"
      sha256 "807d3263da902f29b056328fc966c3244c5a9a2630ff6ce33afac3d7026ee830"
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
