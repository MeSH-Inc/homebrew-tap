class Yolomac < Formula
  desc "One-time macOS developer and agentic workflow setup CLI"
  homepage "https://github.com/MeSH-Inc/yolomac"
  url "https://github.com/MeSH-Inc/yolomac/releases/download/v0.1.0/yolomac-v0.1.0-universal-apple-darwin.tar.gz"
  sha256 "ea4d549eb8aca2766d05267794df9552f6166bcd9c0daae664cbf5ddf34fedcf"
  license "MIT"
  depends_on :macos

  def install
    bin.install "yolomac"
    generate_completions_from_executable(bin/"yolomac", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "yolomac 0.1.0", shell_output("#{bin}/yolomac --version")
    output = shell_output("#{bin}/yolomac list --json")
    assert_match "limits.maxfiles", output
  end
end
