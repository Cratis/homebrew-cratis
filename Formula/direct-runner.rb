class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.256.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.256.0/direct-runner-3.256.0-osx-arm64.tar.gz"
      sha256 "a02c8f203246f55b82882299c677f1bc90a4fc9566dbce0d6c4b2be8e4fff439"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.256.0/direct-runner-3.256.0-osx-x64.tar.gz"
      sha256 "b8e016247191d3bd372f9bb664055365701a8d2d2709138fb9b3af160879bf5a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.256.0/direct-runner-3.256.0-linux-arm64.tar.gz"
      sha256 "da97ea6723d3e20d97f7fb55e3341b5257b8e4bcf1d2b233a48a1f638cc4936c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.256.0/direct-runner-3.256.0-linux-x64.tar.gz"
      sha256 "14060d25a4c2539c234dcbc9ad1823562c8164be7b77faccc23acf1fc3fd76e6"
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
