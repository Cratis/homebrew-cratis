class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.275.4"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.4/direct-runner-3.275.4-osx-arm64.tar.gz"
      sha256 "4d78beed7a63f81c4a909cd8bff77ed69758030de73cbb855d0f55f064516d71"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.4/direct-runner-3.275.4-osx-x64.tar.gz"
      sha256 "bac68b955dfac240fc899129b36b8558fc5135131064e0437c64e35c885bb03b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.4/direct-runner-3.275.4-linux-arm64.tar.gz"
      sha256 "f305cfb677c420d03b4c8f80e672afe5af8db04b998dd9f448a2154afa2bc716"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.275.4/direct-runner-3.275.4-linux-x64.tar.gz"
      sha256 "030760bca680f968ccb2999eb16e61651a72e3d01466819d6e8f305ac40c2afc"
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
