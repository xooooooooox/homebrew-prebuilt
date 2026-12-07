class Vfox < Formula
  desc "Version manager with support for Java, Node.js, Flutter, .NET & more"
  homepage "https://vfox.dev/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/version-fox/vfox/releases/download/v1.1.1/vfox_1.1.1_macos_x86_64.tar.gz"
      sha256 "4fd1fd30440296d77f65a590a001345e79ba83b4160c5bff01b73366d3295301"
    end
    on_arm do
      url "https://github.com/version-fox/vfox/releases/download/v1.1.1/vfox_1.1.1_macos_aarch64.tar.gz"
      sha256 "69eb342c4cddddfd57c24f70e36da72eb42746e8419ba155e2499019198d35a9"
    end
  end

  def install
    bin.install "vfox"
    bash_completion.install "completions/bash_autocomplete" => "vfox"
    zsh_completion.install "completions/zsh_autocomplete" => "_vfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vfox --version")
  end
end
