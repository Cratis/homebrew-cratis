class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.167.1"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.1/cratis-3.167.1-osx-arm64.tar.gz"
      sha256 "2fcb5ca8b7ad6cc0d668eb3678717fdf43bca827ee3e2b036e7d582acfe6affa"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.1/cratis-3.167.1-osx-x64.tar.gz"
      sha256 "e73b8df614ff97ee2f4023f93af6b4d6960b5b460edd26470bc8da6c56a660de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.167.1/cratis-3.167.1-linux-arm64.tar.gz"
      sha256 "44809b9b3914a7403ac44bad37fcf59a0e16530d2dc821a2ba312845d55e8cd9"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.167.1/cratis-3.167.1-linux-x64.tar.gz"
      sha256 "cc066ace31eaf4cb181b4bb83e82dccd600a6c8a224fd70052b8e9265a6c7812"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
