class Devmac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/devmac"
  url "https://github.com/MeSH-Inc/devmac/releases/download/v0.3.0/devmac-v0.3.0-universal-apple-darwin.tar.gz"
  sha256 "64a697d8fd58c8c4724269a7f46e9398ead106c53ea630bbfdcd0b282d1a95bc"
  license "MIT"
  depends_on :macos

  def install
    bin.install "devmac"
    generate_completions_from_executable(bin/"devmac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "devmac 0.3.0", shell_output("#{bin}/devmac --version")
    output = shell_output("#{bin}/devmac list --json")
    assert_match "limits.maxfiles", output
  end
end
