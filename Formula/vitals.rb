class Vitals < Formula
  desc "Health checks and a simpler ./gradlew for Kotlin Multiplatform projects"
  homepage "https://github.com/HiIamTommy/kmp-vitals"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.1/vitals-aarch64-apple-darwin.tar.gz"
      sha256 "fe01b2a0951a7a5f2ab616211d2a998c86855d67dcb94b7a1c5b443947e810a8"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.1/vitals-x86_64-apple-darwin.tar.gz"
      sha256 "e43c7eb3d97fd8fc0cac69b95455a778e53eb318a8326cc8dbc99a27db237ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.1/vitals-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62ee94ac2113804a17e2ddbbf64933703ce43b612dfdc3548d1496d96f73bdb3"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.1/vitals-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1dc32d2dfa92e342e0fa39e15c7172b28f3caa7412df3d9d4c1bd9c0334c41ba"
    end
  end

  def install
    bin.install "vitals"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitals --version")
  end
end
