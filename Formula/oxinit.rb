class Oxinit < Formula
  desc "Service manager and PID 1 for Linux"
  homepage "https://github.com/youhide/oxinit"
  version "0.2.4"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :linux

  on_arm do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.4/oxinit-v0.2.4-aarch64-linux-musl.tar.gz"
    sha256 "6f5a44233e6cc52e916c28b6045f6a0282f48c930b9c7a7543fa042f1c55a4cc"
  end
  on_intel do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.4/oxinit-v0.2.4-x86_64-linux-musl.tar.gz"
    sha256 "1ff0cb18e3a12640b416608cb03a941f69b123b939268797ac9008e0f8747c62"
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
