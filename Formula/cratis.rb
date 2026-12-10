class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.179.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.1/cratis-3.179.1-osx-arm64.tar.gz"
      sha256 "fe4f9cf3ac408931d7e7e85e965427859a9e5111a482d304964e00d389e48f77"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.1/cratis-3.179.1-osx-x64.tar.gz"
      sha256 "4b74a2d9a511f4bc23646ba4ad39b694f8eebe6a9e52aa76dadd8eb5937247cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.179.1/cratis-3.179.1-linux-arm64.tar.gz"
      sha256 "02f62636a5d2b438b12b6c71465d185d7dde199b4ccc1d06538acb445fbc6c84"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.179.1/cratis-3.179.1-linux-x64.tar.gz"
      sha256 "bd3910e1df11aa01b99ee3611f1ce85fc44986b4e6b095712756d13873fe3d2b"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
