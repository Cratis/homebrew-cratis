class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.281.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.0/direct-runner-3.281.0-osx-arm64.tar.gz"
      sha256 "1ad2f978df9f06e70d56ed6be28a07157108e75c013562410021201198c64583"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.0/direct-runner-3.281.0-osx-x64.tar.gz"
      sha256 "c242a7fac0da124a14030cc0722fae534be0e42e4947c7b3d1645ad7e4e42383"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.0/direct-runner-3.281.0-linux-arm64.tar.gz"
      sha256 "7131033179f3986500a8558da459592b05d6f1365ce07f17f6de634a1febbbaa"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.281.0/direct-runner-3.281.0-linux-x64.tar.gz"
      sha256 "4a5a8ca4f6852901ca0835b5871a7e766064fbdd42be34e21add763a2de8e4a5"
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
