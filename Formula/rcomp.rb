class Rcomp < Formula
  desc "Compression and archive tool supporting multiple formats"
  homepage "https://github.com/open-southeners/rcomp"
  url "https://github.com/open-southeners/rcomp/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "e56d157e8fc981e6c1fd05cbcd5be58c93c5ff963faa24024b5c38c17a4f65b6"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install",
           "--locked",
           "--no-default-features",
           "--root", prefix,
           "--path", "crates/rcomp"

    generate_completions_from_executable(
      bin/"rcomp",
      "completions",
    )

    (man1/"rcomp.1").write Utils.safe_popen_read(bin/"rcomp", "man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rcomp --version")
    assert_match "Usage", shell_output("#{bin}/rcomp --help")
  end
end
