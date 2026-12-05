class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.174.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.1/direct-runner-3.174.1-osx-arm64.tar.gz"
      sha256 "5d05dbe370e33e9ea2657dc4398c28e095bbed2b4ab21c5ad487ecd8543896a9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.1/direct-runner-3.174.1-osx-x64.tar.gz"
      sha256 "edf2b9a86c5fabadc201e9a09dd2f56626e783ff9ae0ee2751e39f8461ddfa89"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.1/direct-runner-3.174.1-linux-arm64.tar.gz"
      sha256 "b6a4dfa4d485e57857f6d89597aa294ca7a062f26ababbc3065b83240cf6fe0d"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.174.1/direct-runner-3.174.1-linux-x64.tar.gz"
      sha256 "915af293c40e4f08f46496135c1df10538f70bb0f562f0bb09ef7a2a7b0217f3"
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
