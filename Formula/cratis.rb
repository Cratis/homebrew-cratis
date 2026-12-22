class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.189.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.189.0/cratis-3.189.0-osx-arm64.tar.gz"
      sha256 "1c924cdd7de2a134c72abc7e93480c378757540863b1fc1cfa7b791382540bf1"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.189.0/cratis-3.189.0-osx-x64.tar.gz"
      sha256 "6ab9af730b8c4dd3203328afb566de192dcef9c67a25b58c0beed3cd2918ca5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.189.0/cratis-3.189.0-linux-arm64.tar.gz"
      sha256 "1ac4aa64e29f664c468ad4559539bc58ec29ffce2d8343579216a6df2969b335"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.189.0/cratis-3.189.0-linux-x64.tar.gz"
      sha256 "c4d6c14b29e712780bdb560d566a98a80aac060d9f02e81da32603e896382c1f"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
