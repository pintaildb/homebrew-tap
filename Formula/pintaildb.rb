class Pintaildb < Formula
  desc "Analytical SQL database engine written in Rust"
  homepage "https://pintaildb.github.io/pintaildb/"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.3/pintaildb-v0.4.3-aarch64-apple-darwin.tar.xz"
      sha256 "89f3e0dde3ee1e1fb7783cba0d55946f34cc1e2baebf05bb704315bc0a813bcf"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.3/pintaildb-v0.4.3-x86_64-apple-darwin.tar.xz"
      sha256 "0d94976f091b2cbc8150485ef0d3f7846f063a662b1517e590ce7ed3141bb88a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.3/pintaildb-v0.4.3-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c08327e2c5a9a6704dd13e18015ed912a3bd06c2effd01d285c01ebef33a4d97"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.3/pintaildb-v0.4.3-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "59f520a8fceff17367ef46edd0514b3f8c9fb189bcfd7b09bd6b256c75724700"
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
