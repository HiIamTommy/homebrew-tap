class Vitals < Formula
  desc "Health checks and a simpler ./gradlew for Kotlin Multiplatform projects"
  homepage "https://github.com/HiIamTommy/kmp-vitals"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.10.0/vitals-aarch64-apple-darwin.tar.gz"
      sha256 "e0a41fecadf7ea3bacd59889cc5470921a2331dfefc9d3cef895a12159598e5b"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.10.0/vitals-x86_64-apple-darwin.tar.gz"
      sha256 "50fcaac854468f331708ab1683c7163ae39f71549ef5b7ea20b8531f91ed2cf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.10.0/vitals-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4343cabbe98d21b6d375369e1c7035b58952a098a142935a0954bb9630884ba"
    end
    on_intel do
      url "https://github.com/HiIamTommy/kmp-vitals/releases/download/v0.10.0/vitals-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f8a964be45c6b7fe8ea8fde95cb50427e43cd729e8dc933231a7c6b1a6f588b"
    end
  end

  def install
    bin.install "vitals"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vitals --version")
  end
end
