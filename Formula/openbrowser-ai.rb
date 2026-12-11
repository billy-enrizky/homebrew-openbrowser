class OpenbrowserAi < Formula
  desc "AI-powered browser automation using CodeAgent and CDP"
  homepage "https://docs.openbrowser.me"
  url "https://files.pythonhosted.org/packages/1c/49/fe1ce27d1b4ffacf22c559eca9662c22b1c869cdddf27a5a506b97425339/openbrowser_ai-0.1.122.tar.gz"
  sha256 "6215268ab941cabf7f0c5fec657e4b7b434687822c9a816429a604c9b9d1dcc3"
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
