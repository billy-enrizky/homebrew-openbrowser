class OpenbrowserAi < Formula
  desc "AI-powered browser automation using CodeAgent and CDP"
  homepage "https://docs.openbrowser.me"
  url "https://files.pythonhosted.org/packages/31/64/4e51a383c795f9ec0f1a977b375fe8b58dca161be99c9143d0e4a124d2f5/openbrowser_ai-0.1.123.tar.gz"
  sha256 "cde2776510bdb3120383470e9e25f11c64e07184e55c3f38ac4cb2461341877c"
  license "MIT"

  depends_on "python@3.12"

  def install
    python3 = Formula["python@3.12"].opt_bin/"python3.12"
    venv = Utils.safe_popen_read(python3, "-c", "import venv; print('ok')").strip
    if venv != "ok"
      odie "Python venv module not available"
    end

    system python3, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", "openbrowser-ai==#{version}"
    bin.install_symlink Dir[libexec/"bin/openbrowser*"]
  end

  def post_install
    system bin/"openbrowser-ai", "install"
  rescue StandardError
    opoo "Chromium install skipped. Run 'openbrowser-ai install' manually."
  end

  test do
    assert_match "usage", shell_output("#{bin}/openbrowser-ai --help 2>&1", 0).downcase
  end
end
