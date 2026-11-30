class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.161.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.161.0/cratis-3.161.0-osx-arm64.tar.gz"
      sha256 "3ac135e984a2146e555b4647dfabff10fbc845bcaa3c1abfcc41f8ad71403259"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.161.0/cratis-3.161.0-osx-x64.tar.gz"
      sha256 "94a3bf5dc046658d61494b4254dbe3358a25e13f9f1d24bf75ec6fd216aea8d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.161.0/cratis-3.161.0-linux-arm64.tar.gz"
      sha256 "4f0f52e736e69bfab7709295a6b32a01e74e926a15d970d25478b30d15dffed6"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.161.0/cratis-3.161.0-linux-x64.tar.gz"
      sha256 "9b5c0da394591cfd26b7f4df5a5675a6fdfc3234fce76018af71cff03e5e45b9"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
