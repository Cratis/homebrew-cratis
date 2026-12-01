class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.162.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.1/direct-runner-3.162.1-osx-arm64.tar.gz"
      sha256 "192ead81780cf4f4ee23c54b82308ad6703f01348eb0a153e23fdf5a76e593d0"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.1/direct-runner-3.162.1-osx-x64.tar.gz"
      sha256 "5fbc397edfaa60275edf89ffe758ba784621abaaca3fa391dce15b6dc9af089f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.1/direct-runner-3.162.1-linux-arm64.tar.gz"
      sha256 "d61c1fc84ff4d2d2de0fc09640b85bf8f96692082cbc7d38075524b46832e3ad"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.162.1/direct-runner-3.162.1-linux-x64.tar.gz"
      sha256 "947f14c6a7d93c02f4436ee3e9689edb277a1f1a7e1355878afa75baf4725594"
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
