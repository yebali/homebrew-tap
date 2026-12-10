class Busygit < Formula
  desc "Terminal Git client for people juggling many branches at once"
  homepage "https://github.com/yebali/busygit"
  url "https://github.com/yebali/busygit/archive/refs/tags/v0.0.17.tar.gz"
  version "0.0.17"
  sha256 "56f2af840956461d78e0be737addcfa5e85e7b6273820804f83e250fbab11d9b"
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
