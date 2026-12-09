# The formula of koloq-runtime, written by install/homebrew.sh in koloq-lang/koloq at each
# release: do not edit it here.
class KoloqRuntime < Formula
  desc "Koloq Runtime: runs Koloq programs and applications"
  homepage "https://koloq.org"
  version "1.0.0-rc.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/koloq-lang/koloq/releases/download/b33/koloq-runtime-1.0.0-rc.1-macos-universal.tar.gz"
    sha256 "4778dc5365a45c33a0dc5f5486c28e78e61797e7473dc59c439ac6780b3ffde6"
  end
  on_linux do
    on_intel do
      url "https://github.com/koloq-lang/koloq/releases/download/b33/koloq-runtime-1.0.0-rc.1-linux-x86_64.tar.gz"
      sha256 "5603074fa4c65500742fb3119d8de4329f9cf41ae285f184505345df442f1e8b"
    end
    on_arm do
      url "https://github.com/koloq-lang/koloq/releases/download/b33/koloq-runtime-1.0.0-rc.1-linux-arm64.tar.gz"
      sha256 "aa8ef733cc6e0298ce6cc022b3f60e9220c76494188b88045ba4d905612ffbda"
    end
  end

  conflicts_with "koloq", because: "the kit holds the runtime's commands too"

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
