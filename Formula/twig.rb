class Twig < Formula
  desc "Project tree and read-only file viewer for the Rex terminal"
  homepage "https://github.com/qwe638853/twig"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.0/twig-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "281f28e3b76ad09318abe15aed779c2a5e6199271aa34144a60f79edbeed2340"
    end
    on_intel do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.0/twig-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "022be7814a4b3f2328003bedca14fd63809a71c577db94fa029d99b08b26cdec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.0/twig-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b247765f680050e40b646dc5307cb8d6b1be390234357c2260743de42921d29e"
    end
    on_intel do
      url "https://github.com/qwe638853/twig/releases/download/v0.1.0/twig-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "123e411b726ae2658191d432ec99606ef89b03c92c418ce52a225320a386b9d5"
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
