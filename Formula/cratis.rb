class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.11"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.11/cratis-3.165.11-osx-arm64.tar.gz"
      sha256 "d6224bce71a69003c77159cdc851f3ac59ae30e3ca867a2ccca8bb29b1e45f8e"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.11/cratis-3.165.11-osx-x64.tar.gz"
      sha256 "64cee8c9d53fa4864b6f3f624eb8e3e6cf1c7017d4c4d0ba40c8d1123c929ff6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.11/cratis-3.165.11-linux-arm64.tar.gz"
      sha256 "eb149cbdbf0631e792be254ae09aec6e6c6b5bc7c0471b1eac94880156a705cc"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.11/cratis-3.165.11-linux-x64.tar.gz"
      sha256 "86180b432cd5bcaa9277ed4595a464c60f6c76996a03d8fa34ce9ca98909cfa1"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
