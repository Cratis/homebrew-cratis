class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.22"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.22/cratis-3.165.22-osx-arm64.tar.gz"
      sha256 "804d62c2bb80747550d61ca9d20626e53d25486bb83b847bf18d6a72d148cb18"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.22/cratis-3.165.22-osx-x64.tar.gz"
      sha256 "f42b9044b5f4d0a55a4e29216949dc56bf6afe9bd2056ea37be7fb2b00081dd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.22/cratis-3.165.22-linux-arm64.tar.gz"
      sha256 "642ecf0f721f9199a905124901e94c6ad8926ca2abe5394e7da60ee7fe550a19"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.22/cratis-3.165.22-linux-x64.tar.gz"
      sha256 "54018db7269cddca367b1aae01299426e443974fe9397fb6c0321c4f802329a2"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
