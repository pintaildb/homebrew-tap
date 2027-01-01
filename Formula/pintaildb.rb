class Pintaildb < Formula
  desc "Analytical SQL database engine written in Rust"
  homepage "https://pintaildb.github.io/pintaildb/"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.2/pintaildb-v0.4.2-aarch64-apple-darwin.tar.xz"
      sha256 "2c65da23d4f73e748aaf294f513610c52d23c8ef501028dec40f62f72c0a717d"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.2/pintaildb-v0.4.2-x86_64-apple-darwin.tar.xz"
      sha256 "cd8afb527b2171c551c21e91f459685963eab64faa76e586d9ee55281944fc39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.2/pintaildb-v0.4.2-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b343d3cdeb2937a3a29a3c53c4ed2fd6327c6fff4ab675bb533375ec781a05ab"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.2/pintaildb-v0.4.2-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a38873163482d0e953e03aa7c2aed778924887b66a38a40974c6a170dd65126e"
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
