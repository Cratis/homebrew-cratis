class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.167.2"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.2/direct-runner-3.167.2-osx-arm64.tar.gz"
      sha256 "33f719b251424c7bdbf52b6906e01244189e9d7a38382bf79c14974a8a44bcb6"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.2/direct-runner-3.167.2-osx-x64.tar.gz"
      sha256 "bbdfd9631b608bb4c3df28a4a00dcec851fe4a51f7b28193e626cde921fd11cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.2/direct-runner-3.167.2-linux-arm64.tar.gz"
      sha256 "85df63cf6fd2471c6b63886f18889cda90c3d0a53f1e709f7bd0fa8a0ee9a979"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.167.2/direct-runner-3.167.2-linux-x64.tar.gz"
      sha256 "6db070fa4cdb36ab436912e59c65c1c9be88131c3bf636cb15d7158edb4bcc6b"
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
