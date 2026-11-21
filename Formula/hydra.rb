class Hydra < Formula
  desc "Run only the services a git worktree changed, next to one process-compose stack"
  homepage "https://github.com/santiagotoscanini/hydra"
  head "https://github.com/santiagotoscanini/hydra.git", branch: "main"

  depends_on "go" => :build
  depends_on "f1bonacc1/tap/process-compose"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/hydra"
  end

  test do
    assert_match "run only what a worktree changed", shell_output("#{bin}/hydra help")
  end
end
