class DirectRunner < Formula
  desc "Runs Cratis Direct's agents on your own machine"
  homepage "https://github.com/Cratis/DirectPublic"
  version "3.283.3"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.3/direct-runner-3.283.3-osx-arm64.tar.gz"
      sha256 "e824aaea2d100d8da93aff1999b37143f670ca87fd90876745d6d2d52086ea36"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.3/direct-runner-3.283.3-osx-x64.tar.gz"
      sha256 "6fab92e71ca78f865bf498348ed5493367e23ba8ccb36a124a81a57dcb915f7f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.3/direct-runner-3.283.3-linux-arm64.tar.gz"
      sha256 "ae2c44898c7cfd26a6ac9b9e42074a9a2770a0ba8174e25840054b28feb86358"
    end
    on_intel do
      url "https://github.com/Cratis/DirectPublic/releases/download/v3.283.3/direct-runner-3.283.3-linux-x64.tar.gz"
      sha256 "99fc323f93e63e0332cb35291a72bd2785705b8bb988ffa1d16882484cab3f8e"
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
