class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.6/direct-runner-3.243.6-osx-arm64.tar.gz"
      sha256 "76a81fcfc9ee1293ab04529a105b6822ccc466a9a5b08d5000ba40aa974f7836"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.6/direct-runner-3.243.6-osx-x64.tar.gz"
      sha256 "99dd94f24cef86617eb6e19f855b511a7b5ef2dc825f3f2ad39fb743f30d586b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.6/direct-runner-3.243.6-linux-arm64.tar.gz"
      sha256 "be8dee82f1aa06bcbe43ecbdfbc358f7d785eb718a5c06063cc78c47540c11d4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.6/direct-runner-3.243.6-linux-x64.tar.gz"
      sha256 "032ea3aad82fbd11478c8c06c692813f8b68fad638b5f3919328c9167013c0c5"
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
