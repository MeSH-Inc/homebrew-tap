class Devmac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/devmac"
  url "https://github.com/MeSH-Inc/devmac/releases/download/v0.6.1/devmac-v0.6.1-universal-apple-darwin.tar.gz"
  sha256 "41966c3237243895db9f8092768776fbe2ed9b07047c237b551ce91558505e91"
  license "MIT"
  depends_on macos: :sonoma

  def install
    bin.install "devmac"
    generate_completions_from_executable(bin/"devmac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "devmac 0.6.1", shell_output("#{bin}/devmac --version")
    output = shell_output("#{bin}/devmac list --json")
    assert_match "limits.maxfiles", output
  end
end
