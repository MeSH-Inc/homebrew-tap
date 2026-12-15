class Devmac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/devmac"
  url "https://github.com/MeSH-Inc/devmac/releases/download/v0.4.0/devmac-v0.4.0-universal-apple-darwin.tar.gz"
  sha256 "e07fcd1548f4fd7ec282c8e363f86df613d8ffea04ff03f67fe027d5c9b0f428"
  license "MIT"
  depends_on :macos

  def install
    bin.install "devmac"
    generate_completions_from_executable(bin/"devmac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "devmac 0.4.0", shell_output("#{bin}/devmac --version")
    output = shell_output("#{bin}/devmac list --json")
    assert_match "limits.maxfiles", output
  end
end
