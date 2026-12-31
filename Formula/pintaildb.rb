class Pintaildb < Formula
  desc "Analytical SQL database engine written in Rust"
  homepage "https://pintaildb.github.io/pintaildb/"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.1/pintaildb-v0.4.1-aarch64-apple-darwin.tar.xz"
      sha256 "29ea62bcd7dd34b8293e0b6941560104ec7fe88f81ed45dc19b65d9a848f128c"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.1/pintaildb-v0.4.1-x86_64-apple-darwin.tar.xz"
      sha256 "7c4f0fcfda388cc3163861b6ea8717cd85409e7eea522766103591ab6e578bd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.1/pintaildb-v0.4.1-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "013db76fee9b74e04dba934c60d19ec2e810c50949550a4bab510e6e57f53a5c"
    end
    on_intel do
      url "https://github.com/pintaildb/pintaildb/releases/download/v0.4.1/pintaildb-v0.4.1-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2a183be50d636be0ac4d22387cc8135bb8b4cf9c55b8df951ed2ade243205e06"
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
