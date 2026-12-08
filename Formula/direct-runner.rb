class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.183.7"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.7/direct-runner-3.183.7-osx-arm64.tar.gz"
      sha256 "59eeec5ee5538184602dc786ec586e221bcb837c76e4886a30fd3a097d842dfb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.7/direct-runner-3.183.7-osx-x64.tar.gz"
      sha256 "d6edcdb73a6959f1af014f753b97894880e04254b50227aab16e62b94bfd7281"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.7/direct-runner-3.183.7-linux-arm64.tar.gz"
      sha256 "dd92b9051135ec9d6a8e6ceff69796e32cb92b111540ffd67de20bdae5f54951"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.7/direct-runner-3.183.7-linux-x64.tar.gz"
      sha256 "595cb49b6a57a123568b42824f047f65c83fcbba753061a55aa408b5ab93c4c0"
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
