class Litty < Formula
  desc "Tiny, fast, zero-config terminal emulator"
  homepage "https://gitlab.com/sutipojr/litty"
  version "0.8.19"
  license "MIT"

  # macOS users: `brew install --cask stawan15/tap/litty` (the app bundle).
  depends_on :linux

  if Hardware::CPU.arm?
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c1484d88c5d23fff30b5f59d2524bd7e35770d9f653986557de965407b0fd4e6"
  else
    url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "da7d7004fad8d61cd905d92eebdde29b5bc5735f63e6204f57b05c4958b39756"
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
