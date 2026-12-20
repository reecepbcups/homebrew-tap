class InlayAT101 < Formula
  desc "Real macOS terminal that lives in your desktop"
  homepage "https://github.com/reecepbcups/inlay"
  url "https://github.com/reecepbcups/inlay/releases/download/v1.0.1/Inlay-v1.0.1-macos-arm64.zip"
  version "1.0.1"
  sha256 "e8a5f00a72bde556025acd20dd6461bc04eee3eb344297e1bc5c55f34f66c9d6"
  license "MIT"
  keg_only :versioned_formula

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
        brew services start inlay@1.0.1
    EOS
  end

  test do
    assert_path_exists prefix/"Inlay.app/Contents/MacOS/Inlay"
  end
end
