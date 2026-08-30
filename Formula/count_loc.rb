class CountLoc < Formula
  desc "Source statistics: lines of code, comments, tests and long functions"
  homepage "https://github.com/minjcore/count_loc"
  url "https://github.com/minjcore/count_loc/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "237bbf2cdcfe347724a9bdef64bfb3d06ebacca2681e1d198f40e3862de218a5"
  license "MIT"
  head "https://github.com/minjcore/count_loc.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/count_loc -version")

    (testpath/"hello.go").write <<~GO
      package main

      // a comment
      func main() {}
    GO
    output = shell_output("#{bin}/count_loc -coverage=false #{testpath}")
    assert_match "Go", output
  end
end
