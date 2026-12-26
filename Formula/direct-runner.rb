class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.272.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.0/direct-runner-3.272.0-osx-arm64.tar.gz"
      sha256 "11f7dcf0386e5ba2f086c62a4f378b237efe5016dc8ee5419faca611b6e10644"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.0/direct-runner-3.272.0-osx-x64.tar.gz"
      sha256 "117ff132e00ba52aa1c96de7616a27fe50ba3cba645fb4511a86ace29a59edd0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.0/direct-runner-3.272.0-linux-arm64.tar.gz"
      sha256 "132857a8db347b7878bd347a18f65e42fc6edb8ef3b94c1f1f29003c89780a7a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.272.0/direct-runner-3.272.0-linux-x64.tar.gz"
      sha256 "20121c21fdb7bdf878dfb681e85d3acf16b1cf2be96af72bfd67dd1f84539813"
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
