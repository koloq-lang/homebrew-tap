# The formula of koloq, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class Koloq < Formula
  desc "Koloq Development Kit: compiler, virtual machine, package manager and tools"
  homepage "https://koloq.org"
  version "1.0.0-rc.2+b37"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b37/koloq-1.0.0-rc.2-macos-universal.tar.gz"
    sha256 "680b4f07aa02d7b7444aca3de7a61fa52ec38373e0a02d76c6879593915a6e7c"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b37/koloq-1.0.0-rc.2-linux-x86_64.tar.gz"
      sha256 "854ad0ce379662834aedd6acd1ac7a0db1d566616f37463ec22f9e8face6214f"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b37/koloq-1.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "f60f8e2e5f30e7be84492a867b131caf8f46f0d77b4a1f9e8301111c5d547068"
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
