class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.270.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.1/direct-runner-3.270.1-osx-arm64.tar.gz"
      sha256 "35e69f376fee984857369c1db50de990e37a859a40d0b45c043bf202fb8415a1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.1/direct-runner-3.270.1-osx-x64.tar.gz"
      sha256 "db4a838e0c691fa3de448e2652d981ad35a4c26d3ca943d5b358fe9bea42c30a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.1/direct-runner-3.270.1-linux-arm64.tar.gz"
      sha256 "e7365f50527f2daa8d5ee9eb34f6e73de821784f7dcc7da036c1310faa614886"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.270.1/direct-runner-3.270.1-linux-x64.tar.gz"
      sha256 "02b0b2bfbfff95354602df2971ea479e84eeb21785376f46ae222d59ce6db26e"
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
