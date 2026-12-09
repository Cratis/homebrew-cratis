class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.179.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.0/cratis-3.179.0-osx-arm64.tar.gz"
      sha256 "b3bb1ad9c27164635369455107ceff141707d91d373f27db7e1d3ccc0b17e7af"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.0/cratis-3.179.0-osx-x64.tar.gz"
      sha256 "87f709294ab33adbca7a3a5dc216de9871be7eecd2129c7d75284a6c54369aae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.0/cratis-3.179.0-linux-arm64.tar.gz"
      sha256 "b031003e1f01c07ce4aba8862d49b49b069c6c91f77993cafaf0826b0b4e7900"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.0/cratis-3.179.0-linux-x64.tar.gz"
      sha256 "422334dd759594b445a273760d8e1e9e3d8fbb62fdeea13a947934c5153c87c2"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
