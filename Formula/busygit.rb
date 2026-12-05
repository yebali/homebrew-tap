class Busygit < Formula
  desc "Terminal Git client for people juggling many branches at once"
  homepage "https://github.com/yebali/busygit"
  url "https://github.com/yebali/busygit/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "1396fc03a7874866d76e401963fc4f002d704822fe31d21998bdbc8a322fe843"
  license "MIT"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    <<~EOS
      To follow busygit into the worktree you switched to, add to ~/.zshrc:
        eval "$(busygit shell-init zsh)"
    EOS
  end

  test do
    assert_match "BUSYGIT_CD_FILE", shell_output("#{bin}/busygit shell-init zsh")
  end
end
