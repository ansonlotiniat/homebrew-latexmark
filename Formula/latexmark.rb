class Latexmark < Formula
  include Language::Python::Virtualenv

  desc "Benchmark LaTeX compilation workloads from the terminal"
  homepage "https://github.com/ansonlotiniat/latexmark"
  url "https://github.com/ansonlotiniat/latexmark/releases/download/v0.2.0/latexmark-0.2.0.tar.gz"
  sha256 "1434aec042bc949143c561a3a9f11e7bd21ef92f14ab94b825783c3adb221825"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    output = shell_output("#{bin}/latexmark --list --no-color")
    assert_match "LaTeXMark", output
    assert_match "plain_text", output
  end
end
