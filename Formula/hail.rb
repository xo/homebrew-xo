$pkg     = "github.com/xo/hail"

class Hail < Formula
  desc "a bash compatible shell"
  homepage "https://#{$pkg}"
  head "https://#{$pkg}.git", branch: "main"
  # hail has no variable for its version. Go writes the version into the
  # binary from the tag of the git checkout, as in a release build, so the
  # formula clones the tag instead of downloading an archive.
  url "https://#{$pkg}.git",
    tag:      "v0.1.4",
    revision: "051b428f88c59bac49f75190135ada70ec1e4447"

  depends_on "go" => :build

  def install
    # Homebrew writes .brew_home into the checkout. Go adds +dirty to the
    # version when git shows a file that it does not track.
    system "git", "config", "status.showUntrackedFiles", "no"

    # a release build has no cgo, so that the binary is static
    ENV["CGO_ENABLED"] = "0"
    system "go", "build",
      "-trimpath",
      "-buildvcs=true",
      "-ldflags", "-s -w",
      "-o",       bin/"hail",
      "."
  end

  test do
    assert_match "hail, version v#{version}\n", shell_output("#{bin}/hail --version")
    assert_equal "hi\n", shell_output("#{bin}/hail -c 'echo hi'")
  end
end
