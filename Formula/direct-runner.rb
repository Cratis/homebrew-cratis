class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.251.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.3/direct-runner-3.251.3-osx-arm64.tar.gz"
      sha256 "01e655f51b89d68a247182d8e296a47a3d630378a11cfbab871dd5dced00fb03"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.3/direct-runner-3.251.3-osx-x64.tar.gz"
      sha256 "44d30ab2304d922edcda8cf8625aa93caddae47f2b693f94fe05d44a0a535511"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.3/direct-runner-3.251.3-linux-arm64.tar.gz"
      sha256 "d18805598b102aa57c7905c0629ef7cc9c79f534e263513491c23a23aa617997"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.251.3/direct-runner-3.251.3-linux-x64.tar.gz"
      sha256 "3a050a3d67639620d556301291b09aeef564c4c2c1c40a1c9c47229d758950ed"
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
