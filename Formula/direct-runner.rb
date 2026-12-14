class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.216.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.216.0/direct-runner-3.216.0-osx-arm64.tar.gz"
      sha256 "0ea16f9bf4202059104d457dbe1462151dcc9612fd4599e6d1253e0756b8c693"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.216.0/direct-runner-3.216.0-osx-x64.tar.gz"
      sha256 "f308c555af50411de75359b0a30d0f493eaff2994241a8043d630a662ac02dd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.216.0/direct-runner-3.216.0-linux-arm64.tar.gz"
      sha256 "29b91bb2738d13940f421dd058229578bd294f4a0359e932d87f8455d5942b9a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.216.0/direct-runner-3.216.0-linux-x64.tar.gz"
      sha256 "36a0974f6e9fa1c19f9a747a950f7bebe3135ec3b1d75df248504195a1e4883c"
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
