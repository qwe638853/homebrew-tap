class Twig < Formula
  desc "Project tree and read-only file viewer for the Rex terminal"
  homepage "https://github.com/qwe638853/twig"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.2/twig-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "1e4b757c65bcd2fcc253f1d79a2d7952f3e530804ed0649157b6b77c163bb93a"
    end
    on_intel do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.2/twig-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "2d17aa480d7f1731eecc58f0c317f7fc095e0deafb21fb193ecb2d55b58db997"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.2/twig-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24ebae51647bfe7a829b67c948931e53464feff7a6a5459e7e71a5af2e2265ae"
    end
    on_intel do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.2/twig-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1054f7684a2328368b763606ba6561d66d2f4ff6aee4b019dcf600020870eb1"
    end
  end

  def install
    bin.install "twig"
  end

  def caveats
    <<~EOS
      To add twig to Rex (Cmd+Shift+E opens the tree), run:
        twig setup-rex
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twig --version")
  end
end
