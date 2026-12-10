# The formula of koloq-runtime, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class KoloqRuntime < Formula
  desc "Koloq Runtime: runs Koloq programs and applications"
  homepage "https://koloq.org"
  version "1.0.0-rc.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b35/koloq-runtime-1.0.0-rc.2-macos-universal.tar.gz"
    sha256 "1554a27b13ae7f6f1a8bfa948920fc272e185f4b1490f6a3c92ac64d9b8db8d3"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b35/koloq-runtime-1.0.0-rc.2-linux-x86_64.tar.gz"
      sha256 "a2d8f7f8ab17de92492ed595e162b95e39f967f47b92b19d27d11b41dd4e18b6"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b35/koloq-runtime-1.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "35ec8a32fbb7db2bb0ae7ca08fae16c0e6613acba6027a6604e616ea255a7cc1"
    end
  end

  conflicts_with "koloq", because: "the toolchain holds the runtime's commands too"

  def install
    libexec.install Dir["*"]
    # The commands: every program of bin, not the launchers' .launch files, the launcher
    # itself or the tools' bytecode (bin/kqx).
    (libexec/"bin").children.each do |f|
      next if f.directory? || f.extname == ".launch" || f.basename.to_s == "koloq-launcher"
      bin.install_symlink f if f.executable?
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kqvm --version")
    assert_match version.to_s, shell_output("#{bin}/kqapp --version")
  end
end
