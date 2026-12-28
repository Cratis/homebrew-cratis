class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.4/direct-runner-3.280.4-osx-arm64.tar.gz"
      sha256 "01c437f5c20fec89a0304d8c160ebdf9484ef3731d231eb191f1402d7ae514be"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.4/direct-runner-3.280.4-osx-x64.tar.gz"
      sha256 "61702fc65d2387d6701a59bcd02746af7c631006d3e22a0a81ee22e19b38cf25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.4/direct-runner-3.280.4-linux-arm64.tar.gz"
      sha256 "b7d3f9d42f4418c3c33ea19e12db8715cabe9cbf8ed4304dda1750b2de76e60b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.4/direct-runner-3.280.4-linux-x64.tar.gz"
      sha256 "bd598b75e4c73b1e81ee0cea43105c2d64d223e2fd7c2858dfb4208e07a3d3fa"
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
