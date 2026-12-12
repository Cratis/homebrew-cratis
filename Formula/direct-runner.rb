class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.193.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.193.3/direct-runner-3.193.3-osx-arm64.tar.gz"
      sha256 "b519ac700a300bbf51619243910f80aa1dc79251d3c2fd4ebe670f198242b78b"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.193.3/direct-runner-3.193.3-osx-x64.tar.gz"
      sha256 "6c98d5d6aca8e6a6c60489ea6db4ec792c3927cdd5bd9460fbdef179ade5a62e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.193.3/direct-runner-3.193.3-linux-arm64.tar.gz"
      sha256 "8044c6d580ef8641a6c67425b4899e59da53692b5378520a15cb5de86e8adcf7"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.193.3/direct-runner-3.193.3-linux-x64.tar.gz"
      sha256 "02fdc216b86bfaf89a6360c3c0233953150c91574a656222e7ce18605fa29661"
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
