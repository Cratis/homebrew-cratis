class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.258.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.5/direct-runner-3.258.5-osx-arm64.tar.gz"
      sha256 "83365c4acd37e4083bf710d8d676107401976133145c39767a0419bbcc31d9cf"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.5/direct-runner-3.258.5-osx-x64.tar.gz"
      sha256 "c9001746e1b14fcbf567552c14ccad0ebd8bcc05ae40ae6ffa3da504ed0b4718"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.5/direct-runner-3.258.5-linux-arm64.tar.gz"
      sha256 "1f76a3276c6002599b7f377e2b9f68b286a9fc73a30a0bcec5a7a903d265fff0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.258.5/direct-runner-3.258.5-linux-x64.tar.gz"
      sha256 "0baf0b681db1263a453930ab103a85ff834abab28dd984b19f471a46179c421f"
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
