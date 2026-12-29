class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.285.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.4/direct-runner-3.285.4-osx-arm64.tar.gz"
      sha256 "29c62b45c4a7ad85728c2d2713fddec146f8547ef4c0b2fc95f1324d952dee52"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.4/direct-runner-3.285.4-osx-x64.tar.gz"
      sha256 "cc9564b44ad3d4ab93c7c73e2dc74cf5e9d3f11dd8e92338598f0797d0e0cea2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.4/direct-runner-3.285.4-linux-arm64.tar.gz"
      sha256 "3c0a41fcc23da7a96edf86aaf351b9eb197603adca5ebb97ee6d5359ab9ef2fc"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.285.4/direct-runner-3.285.4-linux-x64.tar.gz"
      sha256 "b30ec3318ce004ef55b061508a9e1d211dcc30fe7127d138e9c0cdc3e3bc7f31"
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
