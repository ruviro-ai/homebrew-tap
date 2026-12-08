class Ruviro < Formula
  desc "Native CLI for running AI coding harnesses through Ruviro"
  homepage "https://ruviro.ai/"
  version "0.21.0"

  on_macos do
    on_arm do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.0/ruviro_0.21.0_darwin_arm64.tar.gz"
      sha256 "14984a1e421c9f9513148755622173c6db3097aee4426f4661a1332fe0472a09"
    end
    on_intel do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.0/ruviro_0.21.0_darwin_amd64.tar.gz"
      sha256 "ff99f2638c1b17ac1d40895eda5b4ce66a4b539195bbf62d9e8d24de86f6ae69"
    end
  end

  on_linux do
    depends_on "libsecret"

    on_arm do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.0/ruviro_0.21.0_linux_arm64.tar.gz"
      sha256 "e48740d7ce7f9fd7fcb7e1c3e84ec5dcf8b2963ce35d8c6a7fd4c84751fc3445"
    end
    on_intel do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.0/ruviro_0.21.0_linux_amd64.tar.gz"
      sha256 "0c988124b3ab9a434a497f9c0f1ffee8d46f5b1b47b270534af1be9ad1f1dd68"
    end
  end

  def install
    bin.install "ruviro"
  end

  test do
    assert_equal "ruviro #{version}", shell_output("#{bin}/ruviro --version").strip
  end
end
