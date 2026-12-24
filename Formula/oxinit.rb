class Oxinit < Formula
  desc "Service manager and PID 1 for Linux"
  homepage "https://github.com/youhide/oxinit"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :linux

  on_arm do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.3/oxinit-v0.2.3-aarch64-linux-musl.tar.gz"
    sha256 "09205909082d807a1a0bbdb2b2a95cf584a95200112d667dfcb838cfd33c7dc9"
  end
  on_intel do
    url "https://github.com/youhide/oxinit/releases/download/v0.2.3/oxinit-v0.2.3-x86_64-linux-musl.tar.gz"
    sha256 "523f95bca6ab8653ff9e9bf7cbaaf476d0dc436300811ffb4b89caf9d90b4723"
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
