class Inlay < Formula
  desc "Real macOS terminal that lives in your desktop"
  homepage "https://github.com/reecepbcups/inlay"
  url "https://github.com/reecepbcups/inlay/releases/download/v0.1.0/Inlay-v0.1.0-macos-arm64.zip"
  version "0.1.0"
  sha256 "2ba0174fc4f32fc2f2a38c83517cc2dc94572f60e12a0c6e784a354e6e0a656e"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    prefix.install "Inlay.app"
  end

  service do
    run opt_prefix/"Inlay.app/Contents/MacOS/Inlay"
    keep_alive true
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start Inlay now and at every login:
        brew services start inlay
    EOS
  end

  test do
    assert_path_exists prefix/"Inlay.app/Contents/MacOS/Inlay"
  end
end
