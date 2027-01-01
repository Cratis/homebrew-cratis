class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.302.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.0/direct-runner-3.302.0-osx-arm64.tar.gz"
      sha256 "270bdee67aaf4b1c358d849e244cb9f6772aa54e3d86420e05c83ce30b85a5f3"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.0/direct-runner-3.302.0-osx-x64.tar.gz"
      sha256 "ff73f136a94c775d5414cb28a73ce90fe303de25086288e9e14e10fce171d6f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.0/direct-runner-3.302.0-linux-arm64.tar.gz"
      sha256 "54759b921680e0d67f3f28704873fa5605db2ad3a0764ce5835b22ffaedff3e4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.302.0/direct-runner-3.302.0-linux-x64.tar.gz"
      sha256 "601c4ff63403cd436892f1397a6cb363476e23d3ce3c0fa614f26c3c6c2b6002"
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
