class LeafMarkdownViewer < Formula
  desc "Terminal Markdown previewer with a GUI-like experience"
  homepage "https://leaf.rivolink.mg/"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/RivoLink/leaf/releases/download/1.29.4/leaf-macos-x86_64"
      sha256 "16f70da28c817b82e70cab7134af7db5837449c557e71a3307272844d48b33b0"
    end
    on_arm do
      url "https://github.com/RivoLink/leaf/releases/download/1.29.4/leaf-macos-arm64"
      sha256 "cd36ba33aa76da050565c04be99d958894e842ccc0b1b8248e01a53918ed4d78"
    end
  end

  conflicts_with "leaf", because: "both install `leaf` binaries"
  conflicts_with "leaf-proxy", because: "both install `leaf` binaries"

  def install
    binary = Dir["leaf-macos-*"].first
    bin.install binary => "leaf"
    (bin/"leaf").chmod 0755
  end

  test do
    (testpath/"test.md").write "# Hello\n\nThis is a **test**."
    output = shell_output("#{bin}/leaf --inline test.md")
    assert_match "Hello", output
  end
end
