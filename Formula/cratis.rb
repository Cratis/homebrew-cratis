class Cratis < Formula
  desc "CLI for inspecting and diagnosing Chronicle event-sourcing stores"
  homepage "https://github.com/Cratis/cli"
  version "3.196.0"

  on_macos do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.196.0/cratis-3.196.0-osx-arm64.tar.gz"
      sha256 "4c184daf346f5f6fc0f01582be53d6220b80323457ccf09b263a80b067ed4a94"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.196.0/cratis-3.196.0-osx-x64.tar.gz"
      sha256 "43d9c5264ff96aca735fb3180fdce45780eb475a4add7a8e553062cb0bf4a9f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Cratis/cli/releases/download/v3.196.0/cratis-3.196.0-linux-arm64.tar.gz"
      sha256 "0b6b08448e6186cb32a2676efeceb930eb401d0a24d30201b73e80a63e9da7b3"
    end
    on_intel do
      url "https://github.com/Cratis/cli/releases/download/v3.196.0/cratis-3.196.0-linux-x64.tar.gz"
      sha256 "c6a1ebdf2989bd49e02054fafb56c0bd732d0b499c5556fb8c2067829f34e4c8"
    end
  end

  def install
    bin.install "cratis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cratis --version")
  end
end
