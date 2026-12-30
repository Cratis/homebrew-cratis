class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.292.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.4/direct-runner-3.292.4-osx-arm64.tar.gz"
      sha256 "e397346a60ece8d0290984080322febe127f8b4101248e5c5de00df08acbd26a"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.4/direct-runner-3.292.4-osx-x64.tar.gz"
      sha256 "581fb848a56d85154e1286bf5d84390220cae4ce9170b3241ffb726943980c3e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.4/direct-runner-3.292.4-linux-arm64.tar.gz"
      sha256 "921ea65a6e772741c461d46669a9548879fc281418069b26f004698009c600a1"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.292.4/direct-runner-3.292.4-linux-x64.tar.gz"
      sha256 "efcdc06b0be3ae641744a61a6bb965e5af2bf0ba0a248231d6f127045fb2273e"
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
