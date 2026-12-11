class OpenbrowserAi < Formula
  desc "AI-powered browser automation using CodeAgent and CDP"
  homepage "https://docs.openbrowser.me"
  url "https://files.pythonhosted.org/packages/96/75/0e45e7a2f14d5072fb1307f6a15ebb1f25b9d14c82d7bacec045265c70e7/openbrowser_ai-0.1.124.tar.gz"
  sha256 "3586c5179e4ce3f6b9623b0bb383bb7770f3064f07302c4ceb6f430beed48eb2"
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
