class Devmac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/devmac"
  url "https://github.com/MeSH-Inc/devmac/releases/download/v0.5.0/devmac-v0.5.0-universal-apple-darwin.tar.gz"
  sha256 "32a2bf7425ceaef8400b932213dd49ff3746285ccda27dbfa674e1e991164a62"
  license "MIT"
  depends_on :macos

  def install
    bin.install "devmac"
    generate_completions_from_executable(bin/"devmac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "devmac 0.5.0", shell_output("#{bin}/devmac --version")
    output = shell_output("#{bin}/devmac list --json")
    assert_match "limits.maxfiles", output
  end
end
