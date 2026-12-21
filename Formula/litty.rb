class Litty < Formula
  desc "Tiny, fast, zero-config terminal emulator"
  homepage "https://gitlab.com/sutipojr/litty"
  version "0.8.17"
  license "MIT"

  # macOS users: `brew install --cask stawan15/tap/litty` (the app bundle).
  depends_on :linux

  if Hardware::CPU.arm?
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "11555ec65e45d927382b1a8fbb44eeff8d8d90b6923f4f6856adac04ef65013d"
  else
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a302ed0a695ab56873cf78d3bae76df9f1aad8a073b26d27a7aa6e3657a66a71"
  end

  def install
    bin.install "litty"
    (share/"applications").install "litty.desktop"
    (share/"icons/hicolor/512x512/apps").install "litty.png"
  end

  test do
    assert_predicate bin/"litty", :executable?
  end
end
