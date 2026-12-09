# The formula of koloq, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class Koloq < Formula
  desc "Koloq Development Kit: compiler, virtual machine, package manager and tools"
  homepage "https://koloq.org"
  version "1.0.0-rc.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b33/koloq-1.0.0-rc.1-macos-universal.tar.gz"
    sha256 "482a9c909170f666b8f25da43f79e53bea9485066d0c26c3a59f62969e5b4177"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b33/koloq-1.0.0-rc.1-linux-x86_64.tar.gz"
      sha256 "98f07d09bbcb3d05d453fb56c6dc7fbd9bba7da0016f1282709582b99c570563"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b33/koloq-1.0.0-rc.1-linux-arm64.tar.gz"
      sha256 "fafd240dd9592751801ea579716003df9ebfcdc2794ce877281e12699590fa4a"
    end
  end

  conflicts_with "koloq-runtime", because: "the kit holds the runtime's commands too"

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
    (testpath/"hello.kq").write <<~NX
      program hello

      import io

      fn main() {
          io.println("hello from Koloq")
      }
    NX
    system bin/"kqc", "hello.kq", "-d", ".", "-kqx", "hello.kqx"
    assert_equal "hello from Koloq\n", shell_output("#{bin}/kqvm hello.kqx")
  end
end
