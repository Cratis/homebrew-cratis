class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.243.5"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.5/direct-runner-3.243.5-osx-arm64.tar.gz"
      sha256 "cb1bac96d842db765574b9454c5f20b5e2f3bd2632444b72361ab0103bfd38ce"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.5/direct-runner-3.243.5-osx-x64.tar.gz"
      sha256 "2039f9253e7a19d867353acaa60da6a2bd9e3aca677843f59a7d99f014f47ec5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.5/direct-runner-3.243.5-linux-arm64.tar.gz"
      sha256 "25a1b0eb286921088c18bf4a942b7257dd0f7c83d03d0f44621894d21c2a7940"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.243.5/direct-runner-3.243.5-linux-x64.tar.gz"
      sha256 "88d7761b7f7a352f94ebf845155d5238ccd007f398a2a5b0a7aff1a35a0cffae"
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
