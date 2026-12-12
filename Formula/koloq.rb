# The formula of koloq, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class Koloq < Formula
  desc "Koloq Development Kit: compiler, virtual machine, package manager and tools"
  homepage "https://koloq.org"
  version "1.0.0-rc.2+b36"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b36/koloq-1.0.0-rc.2-macos-universal.tar.gz"
    sha256 "d6573a1cb9d3c587acf85c61c38717d6d1922cecc2a5a731c8aceb6231744feb"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b36/koloq-1.0.0-rc.2-linux-x86_64.tar.gz"
      sha256 "3fd56ba1aec2bf59386b75603c0fe9f4d8ead224e6dfed18bbdba6fcd9429790"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b36/koloq-1.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "fe83dd0a3fd87c08b3f89755efc79c981667cddc256d57bd5fb8c5f120d91c86"
    end
  end

  conflicts_with "koloq-runtime", because: "the toolchain holds the runtime's commands too"

  def install
    libexec.install Dir["*"]
    # The commands: every program of bin, not the launchers' .launch files, the launcher
    # itself or the tools' bytecode (bin/kqx).
    (libexec/"bin").children.each do |f|
      next if f.directory? || f.extname == ".launch" || f.basename.to_s == "koloq-launcher"
      bin.install_symlink f if f.executable?
    end
  end

  def caveats
    <<~TEXT
      The skills for coding agents (Claude Code, Codex, Gemini CLI...) are linked with:
        koloq skills install --user
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kqvm --version")
    (testpath/"hello.kq").write <<~KQ
      program hello

      import io

      fn main() {
          io.println("hello from Koloq")
      }
    KQ
    system bin/"kqc", "hello.kq", "-d", ".", "--kqx", "hello.kqx"
    assert_equal "hello from Koloq\n", shell_output("#{bin}/kqvm hello.kqx")
  end
end
