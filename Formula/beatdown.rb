# Written by packaging/homebrew/render.sh in beatdown's own repository. Change it there.
class Beatdown < Formula
  desc "Convert folders of audio files to MP3 or FLAC for DJ use in rekordbox"
  homepage "https://github.com/MarkusBecerra/beatdown"
  version "0.2.0"
  license all_of: ["MIT", "LGPL-2.0-only", "LGPL-2.1-or-later", "BSD-3-Clause", "curl", "Zlib", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/MarkusBecerra/beatdown/releases/download/v0.2.0/beatdown-v0.2.0-macos-universal.tar.gz"
      sha256 "b945fb19604e26c1a657e5a1dbefead3709207c9f34273954b82cf5e7d7ac474"

      # YouTube links need yt-dlp, which brings Deno. On older Macs, Homebrew would compile Deno.
      on_sequoia :or_newer do
        depends_on "yt-dlp"
      end
    end
    on_intel do
      url "https://github.com/MarkusBecerra/beatdown/releases/download/v0.2.0/beatdown-v0.2.0-macos-universal.tar.gz"
      sha256 "b945fb19604e26c1a657e5a1dbefead3709207c9f34273954b82cf5e7d7ac474"
    end
  end

  on_linux do
    depends_on "yt-dlp"

    on_arm do
      url "https://github.com/MarkusBecerra/beatdown/releases/download/v0.2.0/beatdown-v0.2.0-linux-arm64.tar.gz"
      sha256 "72d995666de9db370abed5c64e0f6682d61186093c00402b1b36ee0a6689b101"
    end
    on_intel do
      url "https://github.com/MarkusBecerra/beatdown/releases/download/v0.2.0/beatdown-v0.2.0-linux-x86_64.tar.gz"
      sha256 "b38d8dfd2b9e6f386ceffa3584b1b3194a3f109b19e7c31580639053ca5d2203"
    end
  end

  def install
    bin.install "beatdown"
    pkgshare.install "LICENSE.txt", "THIRD-PARTY-NOTICES.txt", "licenses"
  end

  test do
    assert_match "beatdown #{version}", shell_output("#{bin}/beatdown --version")
  end
end
