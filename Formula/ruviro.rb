class Ruviro < Formula
  desc "Native CLI for running AI coding harnesses through Ruviro"
  homepage "https://ruviro.ai/"
  version "0.21.1"

  on_macos do
    on_arm do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.1/ruviro_0.21.1_darwin_arm64.tar.gz"
      sha256 "c85bc43e6b88425825168bbad5ac05d021449ed5500b3d1709cb318864235feb"
    end
    on_intel do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.1/ruviro_0.21.1_darwin_amd64.tar.gz"
      sha256 "973d8d8e337c2fcfc23c8886a33b644dbb6fff1bb068e83da99f08df1808ce8d"
    end
  end

  on_linux do
    depends_on "libsecret"

    on_arm do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.1/ruviro_0.21.1_linux_arm64.tar.gz"
      sha256 "3b84d72644e079f5959e5cd367224d19b95a2ba47d6fcd244cbcf565d030dbe3"
    end
    on_intel do
      url "https://github.com/ruviro-ai/ruviro-cli/releases/download/v0.21.1/ruviro_0.21.1_linux_amd64.tar.gz"
      sha256 "db1fd5d67526ef4430ed257ea05f74825f870d0539aa2dd80670fb684080d6ab"
    end
  end

  def install
    bin.install "ruviro"
  end

  test do
    assert_equal "ruviro #{version}", shell_output("#{bin}/ruviro --version").strip
  end
end
