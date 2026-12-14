class Yolomac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/yolomac"
  url "https://github.com/MeSH-Inc/yolomac/releases/download/v0.2.0/yolomac-v0.2.0-universal-apple-darwin.tar.gz"
  sha256 "ab6b46453036f7c0f7eb16fa3006b8d1fba1ca5154c25db6c72283d9eff9c43b"
  license "MIT"
  depends_on :macos

  def install
    bin.install "yolomac"
    generate_completions_from_executable(bin/"yolomac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "yolomac 0.2.0", shell_output("#{bin}/yolomac --version")
    output = shell_output("#{bin}/yolomac list --json")
    assert_match "limits.maxfiles", output
  end
end
