class Busygit < Formula
  desc "Terminal Git client for people juggling many branches at once"
  homepage "https://github.com/yebali/busygit"
  url "https://github.com/yebali/busygit/archive/refs/tags/v0.0.24.tar.gz"
  version "0.0.24"
  sha256 "6b103da72ac73999d41f3ca2eedd070baa2ef2028267687eb023a50e1f0e94b9"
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
