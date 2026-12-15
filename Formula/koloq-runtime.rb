# The formula of koloq-runtime, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class KoloqRuntime < Formula
  desc "Koloq Runtime: runs Koloq programs and applications"
  homepage "https://koloq.org"
  version "1.0.0-rc.2+b37"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b37/koloq-runtime-1.0.0-rc.2-macos-universal.tar.gz"
    sha256 "007e8afc432ba5b6d953741c5e880ebe7add618672c6bc2c53a22c60f8909c6a"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b37/koloq-runtime-1.0.0-rc.2-linux-x86_64.tar.gz"
      sha256 "431c5643d788749dce7763ad7eba0b6911a8e71845436e036b15d233918af52e"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b37/koloq-runtime-1.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "244b0f385fe21ca9fd16eaa19e4efcfe6b55cb10d66cd8273a78ef6ba3789055"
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
