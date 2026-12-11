class OpenbrowserAi < Formula
  desc "AI-powered browser automation using CodeAgent and CDP"
  homepage "https://docs.openbrowser.me"
  url "https://files.pythonhosted.org/packages/65/f0/23306870a4cf7d3bd06abfe5ca92a97c32a331c9060192b6b6e0a88ad0f5/openbrowser_ai-0.1.125.tar.gz"
  sha256 "966d6b5db8526952a61ea571ba1a0243318ac61b3776826026752b3eb660d0cc"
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
