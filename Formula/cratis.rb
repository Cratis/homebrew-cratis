class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.14"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.14/cratis-3.165.14-osx-arm64.tar.gz"
      sha256 "9ba6fa23e0aeb5c55f4aa250179a9b2fd1119c92ba5badfb90e0ba6fb2460b8e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.14/cratis-3.165.14-osx-x64.tar.gz"
      sha256 "c372919c24e2c46076036b95dbf20b0f9455182fb8a33dabc72a8589b53ad3fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.14/cratis-3.165.14-linux-arm64.tar.gz"
      sha256 "7f5b66758847738e12e9bd25094dd0ff29058c1d47ec5e142a516cef2020608c"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.14/cratis-3.165.14-linux-x64.tar.gz"
      sha256 "0c85c208a69da215d3629c6b9922905295b031bdfd458848721490521513daf4"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
