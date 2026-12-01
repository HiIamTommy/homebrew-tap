class Vitals < Formula
  desc "Health checks and a simpler ./gradlew for Kotlin Multiplatform projects"
  homepage "https://github.com/HiIamTommy/kmp-vitals"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.3.0/vitals-aarch64-apple-darwin.tar.gz"
      sha256 "bca9685b3cdf534afad03d59216834ccfc89d16199dc800014101b0462aa9796"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.3.0/vitals-x86_64-apple-darwin.tar.gz"
      sha256 "40cf2fe8900e0f2f570978671c2cbe1af83f4d525e9b44ec14d3b79954f357db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.3.0/vitals-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b3826606188467eee69ca8898ef1e9a5978bc46590dc348729bc61261a477a3"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.3.0/vitals-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb22a73c68015b19a4860eef211ee98fd977b2fcb7cc7c3ef665943ce1358b44"
    end
  end

  def install
    bin.install "vitals"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitals --version")
  end
end
