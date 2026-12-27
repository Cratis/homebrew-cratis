class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.280.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.2/direct-runner-3.280.2-osx-arm64.tar.gz"
      sha256 "28b8f71b43757857a481edb9fac88a6af6fda95609e2bf8bfe81d7ef775b5662"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.2/direct-runner-3.280.2-osx-x64.tar.gz"
      sha256 "d4b1845a9568334634e966aa6ee2d0903e75478d157854b32f5e4e6d29206707"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.2/direct-runner-3.280.2-linux-arm64.tar.gz"
      sha256 "03f60d4bb2b9e96946e306b31c92cea937a53c1885420b085d7c06c2ae5e4b6c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.280.2/direct-runner-3.280.2-linux-x64.tar.gz"
      sha256 "4bbd9483d4c05504fc6dcd42f25c7036e50b8512f0df9d5391527be833c9cb5c"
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
