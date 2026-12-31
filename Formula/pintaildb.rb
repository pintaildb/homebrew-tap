class Pintaildb < Formula
  desc "Analytical SQL database engine written in Rust"
  homepage "https://pintaildb.github.io/pintaildb/"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.0/pintaildb-v0.4.0-aarch64-apple-darwin.tar.xz"
      sha256 "30940e93ae53a766e2e51ceb10332c8688859f22f5273a7b0e2f06f61c0f2963"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.0/pintaildb-v0.4.0-x86_64-apple-darwin.tar.xz"
      sha256 "a00d5a2604bc4fc82a77ba31968d69f9d54c152171968f882401710944dd0782"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.0/pintaildb-v0.4.0-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "679a2c78c9a8be8f126a637ea812391a4f928ec6176e1f5dad41ef1ad418a803"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.0/pintaildb-v0.4.0-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ebdea2ca686cee6ddf35dd9414436840d47b77d6cf6cca57c72c23fe7adec25"
    end
  end

  def install
    bin.install "bin/pintaildb"
    lib.install Dir["lib/*"]
    include.install "include/pintaildb.h"
    pkgshare.install "licenses"
  end

  test do
    assert_match "42", shell_output("#{bin}/pintaildb -c 'SELECT 42 AS a'")
  end
end
