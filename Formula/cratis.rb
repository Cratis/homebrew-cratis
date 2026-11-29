class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.159.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.159.0/cratis-3.159.0-osx-arm64.tar.gz"
      sha256 "d7593f1b958fe0f177bb9a1c034bea2b83f2c0f8c241c31570fbe79ade801600"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.159.0/cratis-3.159.0-osx-x64.tar.gz"
      sha256 "04c0a37348988cddba0c893093120cd64800dff9c678b32e2eac5a6b5f771e42"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.159.0/cratis-3.159.0-linux-arm64.tar.gz"
      sha256 "fce29e6f37e6ef0016546f2e7689aff54e462b24fa5d1ae679db7f7e073f747a"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.159.0/cratis-3.159.0-linux-x64.tar.gz"
      sha256 "9dbb14ca7b9c7beda55a94d6258722293fa47a2a6454b9c16d9758c9f06a00c3"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
