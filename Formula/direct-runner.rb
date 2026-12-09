class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.185.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.2/direct-runner-3.185.2-osx-arm64.tar.gz"
      sha256 "134c97b871902dc6f5f37869e1eeecb28ae0621c59a401d76686c9440585cad9"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.2/direct-runner-3.185.2-osx-x64.tar.gz"
      sha256 "36213e7cce45218b135f7f4ef587738e327ccd0ef3f98b292ac59fc59875a96e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.2/direct-runner-3.185.2-linux-arm64.tar.gz"
      sha256 "b8eae473809ec0b40d9f4ad4541e5b25a9ad4160fbd04f77ec7edc15f9c2b3f2"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.185.2/direct-runner-3.185.2-linux-x64.tar.gz"
      sha256 "05acdbf6f6059a0c9e5a7c0621b9264197a5f907972e9f5b15c12b6f846ac658"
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
