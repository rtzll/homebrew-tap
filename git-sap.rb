class GitSap < Formula
  desc "Create lightweight Git worktrees with APFS copy-on-write"
  homepage "https://github.com/rtzll/sap"
  url "https://github.com/rtzll/sap/releases/download/v0.3.0/git-sap-0.3.0-macos-arm64.tar.gz"
  sha256 "8c930cee53fb67433055468139284b5d2f8d366d5de73bf379a0abf3a7a2eac1"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    prefix.install "bin", "share", "LICENSE", "THIRD_PARTY_NOTICES.txt",
                   "THIRD-PARTY-NOTICES.md", "UNICODE-LICENSE.txt"
  end

  def caveats
    <<~EOS
      Run `git sap doctor` in a repository to check file sharing.
      If you enabled prewarming, run `git sap cool` in each warmed
      repository before uninstalling.
    EOS
  end

  test do
    assert_equal "git-sap #{version}", shell_output("git sap --version").strip
    assert_path_exists man1/"git-sap.1"
    ENV["GIT_CONFIG_GLOBAL"] = File::NULL
    ENV["GIT_CONFIG_NOSYSTEM"] = "1"
    system "git", "init", "-q", "--template=", "-b", "main", "repo"
    cd "repo" do
      (Pathname.pwd/".gitignore").write "target/\n"
      system "git", "add", ".gitignore"
      system "git", "-c", "user.name=Sap", "-c", "user.email=sap@example.org", "commit", "-qm", "seed"
      (Pathname.pwd/"target/data").write "original"
      path = shell_output("git sap new -b fix ../copy --include target --print-path").strip
      assert_equal (testpath/"copy").realpath.to_s, path
      assert_equal "original", (testpath/"copy/target/data").read
      File.write(testpath/"copy/target/data", "edited")
      assert_equal "original", (Pathname.pwd/"target/data").read
      system "git", "sap", "remove", "../copy"
    end
  end
end
