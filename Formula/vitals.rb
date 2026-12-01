class Vitals < Formula
  desc "Health checks and a simpler ./gradlew for Kotlin Multiplatform projects"
  homepage "https://github.com/HiIamTommy/kmp-vitals"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.2/vitals-aarch64-apple-darwin.tar.gz"
      sha256 "94f7fd51b55de7935a042f47bdc2471df508b53eb28609a7b0372c180e4151cb"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.2/vitals-x86_64-apple-darwin.tar.gz"
      sha256 "37bfae65e93e45bef3b69f6b74aeb577912b81a7c448bf7729e2c9dea920bfe5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.2/vitals-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc88ccc5c7bebfc1e8161be6f5f1c731c5321a0c6d7498b549e576c4e887251b"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.2/vitals-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c07bec86e700ceea1ede9f12db4919e5aaaa8a13a8483ade323e1320aca2aed"
    end
  end

  def install
    bin.install "vitals"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitals --version")
  end
end
