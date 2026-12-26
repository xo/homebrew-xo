class Usql < Formula
  desc "universal command-line interface for SQL databases"
  homepage "https://usql.app"
  head "https://github.com/xo/usql.git", branch: "main"
  url "https://github.com/xo/usql/archive/v0.22.1.tar.gz"
  sha256 "8cf1289f427268031e41a5c8ba6a3d843b0a26fc8f6da346f59e9531323c2a83"

  depends_on "go" => :build

  def install
    # the same build as build.sh makes for a release archive, with the same
    # tags. DuckDB and SQLite need cgo
    ENV["CGO_ENABLED"] = "1"
    pkg = "github.com/xo/usql/text"
    system "go", "build",
      "-trimpath",
      "-tags",    Utils.safe_popen_read("./build.sh", "-T").strip,
      "-ldflags", "-s -w -X #{pkg}.CommandName=usql -X #{pkg}.CommandVersion=#{version}",
      "-o",       bin/"usql",
      "."
    # usql writes its own man pages
    {
      "man"           => "usql.1",
      "usql-commands" => "usql-commands.1",
      "usqlrc"        => "usqlrc.5",
    }.each do |name, page|
      (buildpath/page).write Utils.safe_popen_read(bin/"usql", "__docs", name)
    end
    man1.install "usql.1", "usql-commands.1"
    man5.install "usqlrc.5"
  end

  def caveats
    <<~EOS
      To open a database through ODBC, usql needs an ODBC driver manager:
        brew install unixodbc
    EOS
  end

  test do
    assert_match "usql #{version}", shell_output("#{bin}/usql --version")
    assert_equal "3\n", shell_output("#{bin}/usql -X -t -A -c 'select 1+2' sqlite3::memory:")
    assert_equal "3\n", shell_output("#{bin}/usql -X -t -A -c 'select 1+2' duckdb:")
  end
end
