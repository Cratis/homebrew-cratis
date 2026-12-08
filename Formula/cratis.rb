class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.177.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.177.0/cratis-3.177.0-osx-arm64.tar.gz"
      sha256 "e33617e6ea99c74422bdbc5642037a87c92fd98e8bf88d1ed5898cc8242bfd2e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.177.0/cratis-3.177.0-osx-x64.tar.gz"
      sha256 "c96024fb80a1262ef5ad27bb203cb3c98be9e80b407912af670c760c825d45f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.177.0/cratis-3.177.0-linux-arm64.tar.gz"
      sha256 "80f251c778f709992490c52fcae527bc55aed5114a71a007aaaf300c8ac53d0f"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.177.0/cratis-3.177.0-linux-x64.tar.gz"
      sha256 "01938a9a8c7f8d3e1d7d5e3e3aea7961ed14d38737f41af230c579945483b176"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
