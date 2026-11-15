class AiWrappedYear < Formula
  desc "Your year with AI coding tools, as a story you can share"
  homepage "https://aiyearwrapped.com/"
  url "https://registry.npmjs.org/ai-wrapped-year/-/ai-wrapped-year-0.4.2.tgz"
  sha256 "0039d7ae2ff874e9ba0bffdc840b4a1e2358dd0240dc821f10935d9f4601edc2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "your year with AI coding tools", shell_output("#{bin}/ai-wrapped-year --help")
  end
end
