class Npmassacre < Formula
  desc "Find node_modules directories, see their sizes, and remove selected installations"
  homepage "https://github.com/lndgalante/npmassacre"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lndgalante/npmassacre/releases/download/v0.1.0/npmassacre-macos-arm64.tar.gz"
      sha256 "d5dc4f760126fbddb42fd3780c7d087918c472a4e59c8c6ba5ae272389179341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lndgalante/npmassacre/releases/download/v0.1.0/npmassacre-linux-arm64.tar.gz"
      sha256 "7acfdc390694dca672e755eb7014f7a1e44756d522429727d7908c63dc5bbaf9"
    end
    on_intel do
      url "https://github.com/lndgalante/npmassacre/releases/download/v0.1.0/npmassacre-linux-x86_64.tar.gz"
      sha256 "89548870a83d79a7989aaf210f504b58206289131fb20874c6ddeb9650144391"
    end
  end

  def install
    bin.install "npmassacre"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/npmassacre --version")
    (testpath/"app/node_modules").mkpath
    output = shell_output("#{bin}/npmassacre --json --no-size #{testpath}")
    assert_match "app/node_modules", output
  end
end
