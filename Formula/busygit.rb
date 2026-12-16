class Busygit < Formula
  desc "Terminal Git client for people juggling many branches at once"
  homepage "https://github.com/yebali/busygit"
  url "https://github.com/yebali/busygit/archive/refs/tags/v0.0.21.tar.gz"
  version "0.0.21"
  sha256 "8fc1cd1a61b52fb12c6b3035fb414b32c23af9bbd8e7a1874dcc55626b8b5377"
  license "MIT"

  depends_on "go" => :build
  depends_on "git"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    <<~EOS
      To follow busygit into the selected worktree on exit, add the matching shell hook:
        ~/.zshrc: eval "$(busygit shell-init zsh)"
        ~/.bashrc: eval "$(busygit shell-init bash)"
    EOS
  end

  test do
    %w[bash zsh].each do |shell|
      assert_match "BUSYGIT_CD_FILE", shell_output("#{bin}/busygit shell-init #{shell}")
    end
  end
end
