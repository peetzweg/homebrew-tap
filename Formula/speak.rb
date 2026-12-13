class Speak < Formula
  desc "Like say(1), with the best open text-to-speech model, running locally"
  homepage "https://github.com/peetzweg/speak"
  version "0.2.0"
  # speak is MIT OR Apache-2.0; the bundled espeak-ng is GPL-3.0-or-later.
  license all_of: [{ any_of: ["MIT", "Apache-2.0"] }, "GPL-3.0-or-later"]

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/peetzweg/speak/releases/download/v0.2.0/speak-0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "e430ceb78a9c9a73bd52f5a9d4eff3aa6e9fb8bc8e5b1c046b73ecfd4073f378"
  end

  on_linux do
    on_intel do
      url "https://github.com/peetzweg/speak/releases/download/v0.2.0/speak-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c64a0fa28d78eb58e7c7c47934e419f3b9f161989ef2c791e26f4fb9760aa25b"
    end
    on_arm do
      url "https://github.com/peetzweg/speak/releases/download/v0.2.0/speak-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b53b00694c646ef280bb3a9aaa677cdc10ddbfa219f5e8b067031f6302059354"
    end
  end

  conflicts_with "espeak-ng", because: "both install a `speak` executable"

  def install
    bin.install "bin/speak"
    # speak finds its espeak-ng in <prefix>/libexec/speak, next to its own bin/.
    libexec.install "libexec/speak"
    prefix.install "LICENSE-MIT", "LICENSE-APACHE", "NOTICE", "licenses"
  end

  def caveats
    <<~EOS
      The first run downloads the Kokoro model (354 MB) into ~/.local/share/speak.
      For agents: `speak --background "Build finished"`, and `speak stop`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/speak --version")
    # The bundled espeak-ng reads the Spanish voice; no model is needed for --analyze.
    ENV["SPEAK_NO_DOWNLOAD"] = "1"
    assert_match "ˈola", shell_output("#{bin}/speak --analyze -v ef_dora hola")
  end
end
