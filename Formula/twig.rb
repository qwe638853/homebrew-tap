class Twig < Formula
  desc "Project tree and read-only file viewer for the Rex terminal"
  homepage "https://github.com/qwe638853/twig"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.1/twig-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7b9655a4917d2c6d23957d5f1dbe86eb0643580f7f84c9d66c2454ba268cc6c8"
    end
    on_intel do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.1/twig-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "a21f244599288e885ed04fd7087cc6329b50c909626edd37382cc113a6b132b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.1/twig-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c07ba0ad22cf847babfbb27920ff31e75ce3ae089fe5a5b0b0b0dfdaffbc00a"
    end
    on_intel do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.1/twig-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45cefea0a19965f941d2c4536b5589bb921cdcaa1c0846cfa6448e1790db4875"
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
