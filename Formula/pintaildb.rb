class Pintaildb < Formula
  desc "Analytical SQL database engine written in Rust"
  homepage "https://pintaildb.github.io/pintaildb/"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.4/pintaildb-v0.4.4-aarch64-apple-darwin.tar.xz"
      sha256 "17cd7e13fab94fa8af4c859bd343db015a389581da0aa46940a4aa9ac8e4527e"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.4/pintaildb-v0.4.4-x86_64-apple-darwin.tar.xz"
      sha256 "b7b0105a10b550b6051cfeb104c2032c5b308095edeb8fe35a3428dad960d700"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.4/pintaildb-v0.4.4-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b2b0a12cc3d7238255d5bb7408439e4bdba40a23079d88f0b22c9a168bbd3844"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.4/pintaildb-v0.4.4-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bdbb49a09f4b25c3a4b36f5272e699d5b9ed8367706cae8f52d3536424ad74c4"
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
