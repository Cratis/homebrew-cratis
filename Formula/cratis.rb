class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.197.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.197.0/cratis-3.197.0-osx-arm64.tar.gz"
      sha256 "16af8fc0019ecd0302eb345165d589c8b970d5b86543a4d0be14e11cac8491cc"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.197.0/cratis-3.197.0-osx-x64.tar.gz"
      sha256 "f42b83f3bb95a5c704dd59a968faaf930a70157ea6bc014949e8c642d4546a0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.197.0/cratis-3.197.0-linux-arm64.tar.gz"
      sha256 "b262aa06b2d33418e9cfed6d1ef05147dbb19288e614abd3c5db737f6c6ec390"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.197.0/cratis-3.197.0-linux-x64.tar.gz"
      sha256 "26348198cda77581a797d4a359d273ffacd44bc6c540dd7677e0f5a2e2ceb283"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
