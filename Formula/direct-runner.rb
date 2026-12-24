class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.262.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.1/direct-runner-3.262.1-osx-arm64.tar.gz"
      sha256 "5ec0c42562991ab48a06c8e08f760843b28dfe3a4fc6375c92cefd8b4078be5e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.1/direct-runner-3.262.1-osx-x64.tar.gz"
      sha256 "f70e9de7e771bd91268753c38a9ae80d38ba1dce8dda2e0e19fa70bf5bedcf25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.1/direct-runner-3.262.1-linux-arm64.tar.gz"
      sha256 "14f49e7bd88de75a7817c0080a5772ebdef16f6b32dc58e6925357e95dbb969c"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.262.1/direct-runner-3.262.1-linux-x64.tar.gz"
      sha256 "9fbbcde7289ec301bb4308a06afa4067a303b03a8e8a7132b979e46db7c42267"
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
