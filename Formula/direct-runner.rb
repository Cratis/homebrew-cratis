class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.242.6"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.6/direct-runner-3.242.6-osx-arm64.tar.gz"
      sha256 "1cc7f13aab1b862e756b4abd2bc45c837223619aed867f7c4725a30291f1c9a4"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.6/direct-runner-3.242.6-osx-x64.tar.gz"
      sha256 "c70960df4b13bf58ae422f0625fe21b16692ca5031be7233314a42e588595886"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.6/direct-runner-3.242.6-linux-arm64.tar.gz"
      sha256 "9e54ca0fe6551c47012707296a75b0efec54a5af7e481075f511549b780bf4e8"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.242.6/direct-runner-3.242.6-linux-x64.tar.gz"
      sha256 "31989e58030c8abc93c9948d9f9384fab90ca91e2d6401d308d4f70f0995145a"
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
