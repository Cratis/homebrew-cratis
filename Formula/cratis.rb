class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.165.8"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.8/cratis-3.165.8-osx-arm64.tar.gz"
      sha256 "df272f274f736c00c0b625eed78d57f5338be5b4652ea9d32a4c4fbb7a71d513"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.8/cratis-3.165.8-osx-x64.tar.gz"
      sha256 "7b8311e067ed078377b0d201eb3c3577fb44b41757b85adabaf24c6eb2162bbb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.165.8/cratis-3.165.8-linux-arm64.tar.gz"
      sha256 "ec8d4fd0435d7b9f50cd6f83477790c1cc51e9edf763e1ef427aafb4ad010de7"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.165.8/cratis-3.165.8-linux-x64.tar.gz"
      sha256 "78a4bea8828c9148e475bf11129bf945673a81a22548b30bd0691448dd2ef347"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
