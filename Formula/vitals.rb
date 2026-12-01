class Vitals < Formula
  desc "Health checks and a simpler ./gradlew for Kotlin Multiplatform projects"
  homepage "https://github.com/HiIamTommy/kmp-vitals"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.0/vitals-aarch64-apple-darwin.tar.gz"
      sha256 "6601d9dc8edd88ed05b4e1da78775b4ca91c137b65cb5fc54f54b096eeffeee7"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.0/vitals-x86_64-apple-darwin.tar.gz"
      sha256 "7c25b7d5c4013d1942e446019ddea027733584e627c13ba69abef2f0d168f00b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.0/vitals-aarch64-unknown-linux-musl.tar.gz"
      sha256 "021fb00bc3c316fed01e1feb472589da9af76a1b536175aea0f58bee36157d45"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.1.0/vitals-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a781773be0b736aac7b6e62220588bf9faaef9b40a47325fee330c499cabb983"
    end
  end

  def install
    bin.install "vitals"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitals --version")
  end
end
