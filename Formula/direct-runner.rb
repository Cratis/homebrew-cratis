class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.154.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.0/direct-runner-3.154.0-osx-arm64.tar.gz"
      sha256 "98f062515ee74352a8a0602d723df1ded02d6074326d046f4a6fcb1cb316e77e"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.0/direct-runner-3.154.0-osx-x64.tar.gz"
      sha256 "f71eacc9f789f0485939b50ebaf8030503c6299cfc5d057aa6a91fe3bad4763b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.0/direct-runner-3.154.0-linux-arm64.tar.gz"
      sha256 "82472989f14cecf4f477441e6c2e400e683455adc846a4f2ce1e8310a5052058"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.154.0/direct-runner-3.154.0-linux-x64.tar.gz"
      sha256 "a971409c8a09cb9c06ac569b49d1aa7f0c137728d46828985f7ae44334ca972b"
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
