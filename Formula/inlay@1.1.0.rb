class InlayAT110 < Formula
  desc "Real macOS terminal that lives in your desktop"
  homepage "https://github.com/reecepbcups/inlay"
  url "https://github.com/reecepbcups/inlay/releases/download/v1.1.0/Inlay-v1.1.0-macos-arm64.zip"
  version "1.1.0"
  sha256 "9384b45d6cf60616d32c652de278c85995e4eecb67dfdc290f646bcab2446d0b"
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
        brew services start inlay@1.1.0
    EOS
  end

  test do
    assert_path_exists prefix/"Inlay.app/Contents/MacOS/Inlay"
  end
end
