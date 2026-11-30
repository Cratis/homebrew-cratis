class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.159.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.2/direct-runner-3.159.2-osx-arm64.tar.gz"
      sha256 "51d8ce94bab831307671fcb80f23148ac594c9eabc07c9782551c43649cfeba7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.2/direct-runner-3.159.2-osx-x64.tar.gz"
      sha256 "b190a4bad21cc8f1998974a02c09d31effc77f5bfd7ced5349e339ba1c7d975d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.2/direct-runner-3.159.2-linux-arm64.tar.gz"
      sha256 "aa5f8391091b490d7de00d90f3783e7b2ae1ededc6dece7189797911c131f45a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.159.2/direct-runner-3.159.2-linux-x64.tar.gz"
      sha256 "e46417a898ba7545fc2dbc718a11ff01905cb066da6606741d5ab99285da82e4"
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
