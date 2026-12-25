class Oxinit < Formula
  desc "Service manager and PID 1 for Linux"
  homepage "https://github.com/youhide/oxinit"
  version "0.2.5"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :linux

  on_arm do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.5/oxinit-v0.2.5-aarch64-linux-musl.tar.gz"
    sha256 "b43b0e3299878d439b39d99e578361dc21078f24622ac22f95c082e3dc804022"
  end
  on_intel do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.5/oxinit-v0.2.5-x86_64-linux-musl.tar.gz"
    sha256 "17d8eeaed058f29de8a7bf06e92d18fe9ba84a067d212ea94ce4d5e55e7780a3"
  end

  def install
    bin.install "oxinit", "oxctl", "oxlogd"
    doc.install "UNIT_FORMAT.md"
  end

  test do
    system "#{bin}/oxinit", "--version"
    system "#{bin}/oxctl", "--version"
    system "#{bin}/oxlogd", "--version"
  end
end
