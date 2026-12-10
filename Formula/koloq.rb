# The formula of koloq, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class Koloq < Formula
  desc "Koloq Development Kit: compiler, virtual machine, package manager and tools"
  homepage "https://koloq.org"
  version "1.0.0-rc.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b35/koloq-1.0.0-rc.2-macos-universal.tar.gz"
    sha256 "05e3c583fd5bc6f836f80567081ac20921a686e7a04906729960129600296be4"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b35/koloq-1.0.0-rc.2-linux-x86_64.tar.gz"
      sha256 "be994cda31d599595255ab86518f63d11029c5d764b81304af2e1141af1251bd"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b35/koloq-1.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "2d324a9496b352ed6fee1e2529bdcfddac7a72da2800ecc515a4afbfa759d242"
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
