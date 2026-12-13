class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.205.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.0/direct-runner-3.205.0-osx-arm64.tar.gz"
      sha256 "19c2f0772d5e4479d770bd2da92bc271b3fcabbd0727f823e57ef5ffef68f20b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.0/direct-runner-3.205.0-osx-x64.tar.gz"
      sha256 "9188f4d63b5ad61738a59723cbcb359eadf0282b7c8a269cee80b8070abd8abb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.0/direct-runner-3.205.0-linux-arm64.tar.gz"
      sha256 "26679c7bfb43e60f0a8948573394b90b89a7113d31d337df643a069f10829246"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.205.0/direct-runner-3.205.0-linux-x64.tar.gz"
      sha256 "8aa2ab92fa95718a4eb321fec6eb3d1a1351a24f0054e5a2118ecd38fe18dd9b"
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
