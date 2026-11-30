class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.160.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.3/direct-runner-3.160.3-osx-arm64.tar.gz"
      sha256 "e6e2a1b11e39ee7eab79885db523291e4b807cf298fbd2caec2bbd3dde412d30"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.3/direct-runner-3.160.3-osx-x64.tar.gz"
      sha256 "6f43a41a303f7cdda08da828a013b67321741f0d841484e232fb889712ae50e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.3/direct-runner-3.160.3-linux-arm64.tar.gz"
      sha256 "6bb4c4746cec76456a8518e1155a62a5a08167b1fad979534edb7f552475a5f5"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.160.3/direct-runner-3.160.3-linux-x64.tar.gz"
      sha256 "da1c4ab83f189ee4e9859e8266dd8e1301c9b282ba69897ad4975bbe9875bda4"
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
