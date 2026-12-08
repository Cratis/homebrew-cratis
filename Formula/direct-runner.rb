class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.183.8"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.8/direct-runner-3.183.8-osx-arm64.tar.gz"
      sha256 "5a001568da4cbd3131e848caf6d90b186b1347a404660aa79e20b746af87572c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.8/direct-runner-3.183.8-osx-x64.tar.gz"
      sha256 "dc88ae150786d0f7e9d9c17fc86d39d5206a0f8a8c8a6a0ab02bc0ecc0190bea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.8/direct-runner-3.183.8-linux-arm64.tar.gz"
      sha256 "eab721ba68b76bd1bc14b778385182f060a25fd30f083c67c3019867082cfeeb"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.183.8/direct-runner-3.183.8-linux-x64.tar.gz"
      sha256 "3eb51081e4284140004b6f2bb7ae71294bf48812bf227d96a4e41d88693d62bd"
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
