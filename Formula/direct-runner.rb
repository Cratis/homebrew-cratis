class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.12"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.12/direct-runner-3.242.12-osx-arm64.tar.gz"
      sha256 "77e00074d80d2bd57fa87b38c7bfc924c9c36c18d0438682fb239134a5d51da6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.12/direct-runner-3.242.12-osx-x64.tar.gz"
      sha256 "5c4049c3d22f65368f33f2517e142f1707f7108fd92a92844c27e65b4bfc7b9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.12/direct-runner-3.242.12-linux-arm64.tar.gz"
      sha256 "ddc5a255387a25da9297ab15a8626499676b75889d0c086eaf5adf621d95a757"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.12/direct-runner-3.242.12-linux-x64.tar.gz"
      sha256 "84d7f9be2bc01d618dffb9c8abacfc9e38519474de30f8e3252528cf810dba6e"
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
