class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.28"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.28/cratis-3.165.28-osx-arm64.tar.gz"
      sha256 "91d0ac726cbdfa5b8f1230f806da1139555a9abbb8cd4735c8396e91f9cab052"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.28/cratis-3.165.28-osx-x64.tar.gz"
      sha256 "0176e5911ec141114ff5fb3968fce6a5cb24f6e03a5ddbd7c78e826c27c4892b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.28/cratis-3.165.28-linux-arm64.tar.gz"
      sha256 "26bb8fb8fea52680609146c5aaf7a2bfe06576d87ed8e291969467f39ee78866"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.28/cratis-3.165.28-linux-x64.tar.gz"
      sha256 "aca40cf899d533ddc3ce0e30351a83b8e703b77b7529873078bd0d34c7915c9b"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
