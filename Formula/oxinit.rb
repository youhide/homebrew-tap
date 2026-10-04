class Oxinit < Formula
  desc "Service manager and PID 1 for Linux"
  homepage "https://github.com/youhide/oxinit"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :linux

  on_arm do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.0/oxinit-v0.2.0-aarch64-linux-musl.tar.gz"
    sha256 "8de945ab4a4e4f1184a3e0db424394ad1c647180b2170e07a48a53ff63f04440"
  end
  on_intel do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.0/oxinit-v0.2.0-x86_64-linux-musl.tar.gz"
    sha256 "c1b2cb43842a100a28d4b39d26359ff31de7f410c57fca82cdfeffae80385f08"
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
