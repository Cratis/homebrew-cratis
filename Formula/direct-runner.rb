class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.11"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.11/direct-runner-3.242.11-osx-arm64.tar.gz"
      sha256 "7471f5e7fa681ea842203303aef8ac2d6596049a7c3159ef3536922c6ae8aa3f"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.11/direct-runner-3.242.11-osx-x64.tar.gz"
      sha256 "4dac7d32b4c7240451d8d9ef8f1b9c9409ea114f97901ca4a7004bc7ab330c2d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.11/direct-runner-3.242.11-linux-arm64.tar.gz"
      sha256 "3ce180ca887bfb57b802779cb8b16c0a1da070668e21a7f4b3230e293fe29190"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.11/direct-runner-3.242.11-linux-x64.tar.gz"
      sha256 "728bca1f359c6cf957c250432b38f9e31312260138db9c2ce1c5ccb9f477d585"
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
