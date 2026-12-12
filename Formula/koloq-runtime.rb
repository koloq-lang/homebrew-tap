# The formula of koloq-runtime, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class KoloqRuntime < Formula
  desc "Koloq Runtime: runs Koloq programs and applications"
  homepage "https://koloq.org"
  version "1.0.0-rc.2+b36"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b36/koloq-runtime-1.0.0-rc.2-macos-universal.tar.gz"
    sha256 "4e745ca6b49678a9d9aa424b5ef9a8a6817b9bd190ad29930e7d46199a82559d"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b36/koloq-runtime-1.0.0-rc.2-linux-x86_64.tar.gz"
      sha256 "fbbce4c03e7832ceac294cf3144688ef704ac9a2869c6acef273560a807a37dc"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b36/koloq-runtime-1.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "20ec944a24030dcaeadd151bbc2b5f189d3a40c8064977ba3f1e43652cfb769f"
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
