class Hn < Formula
  desc "Read Hacker News stories and comment threads in your terminal"
  homepage "https://github.com/Shaance/hn"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.6.0/hn-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "38d8cfdb056aea43d437df8f9c66b736b348f5a9dc9f00d11128a429a2b000c4"
    end
    on_intel do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.6.0/hn-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "998dc16b535f09a06e4e3f3934fd1e92a934dbd6d74431a30c25a37d120da837"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.6.0/hn-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb48aa367d37934119e510b7bd2aab47dff8c9f31e40063782cf10ca3e050283"
    end
    on_intel do
      url "https://github.com/Shaance/hn/releases/download/tui-v0.6.0/hn-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9fdb645d5b2fce18960266a4849764e3d3f35020fe3ced8fd1c6442da0337de4"
    end

    depends_on "openssl@3"
  end

  def install
    bin.install "hn"
  end

  test do
    assert_equal "hn #{version}\n", shell_output("#{bin}/hn --version")
  end
end
