class Devmac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/devmac"
  url "https://github.com/MeSH-Inc/devmac/releases/download/v0.6.0/devmac-v0.6.0-universal-apple-darwin.tar.gz"
  sha256 "ef3f720d947d0bb345c36bcefc727f8c525cd50ed0792d959a75c59f6c4c5754"
  license "MIT"
  depends_on macos: :sonoma

  def install
    bin.install "devmac"
    generate_completions_from_executable(bin/"devmac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "devmac 0.6.0", shell_output("#{bin}/devmac --version")
    output = shell_output("#{bin}/devmac list --json")
    assert_match "limits.maxfiles", output
  end
end
