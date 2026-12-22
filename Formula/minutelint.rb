class Minutelint < Formula
  desc "Find the GitHub Actions minutes your workflows waste"
  homepage "https://github.com/kundan121/minutelint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kundan121/minutelint/releases/download/v0.1.1/minutelint_0.1.1_darwin_arm64.tar.gz"
      sha256 "df52ebfc7dbcc322a1cee838793e121c6653077ea181af801bb62cf4f480b5ba"
    end
    on_intel do
      url "https://github.com/kundan121/minutelint/releases/download/v0.1.1/minutelint_0.1.1_darwin_amd64.tar.gz"
      sha256 "f790fa4a01eeb58f2f45a330644cbda97dd76977b5ca7769d7528a11c4530200"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kundan121/minutelint/releases/download/v0.1.1/minutelint_0.1.1_linux_arm64.tar.gz"
      sha256 "a40b9f24db943b2570857ba6becdf0bb3a834a26da6a36e4f470d11d230ff420"
    end
    on_intel do
      url "https://github.com/kundan121/minutelint/releases/download/v0.1.1/minutelint_0.1.1_linux_amd64.tar.gz"
      sha256 "d2d1449610a33f876376a348120233e3b2d88ed5fe4206915a4da558ac829835"
    end
  end

  def install
    bin.install "minutelint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/minutelint --version")

    (testpath/"ci.yml").write <<~YAML
      on: push
      jobs:
        build:
          runs-on: ubuntu-latest
          steps:
            - run: echo hi
    YAML
    assert_match "ML001", shell_output("#{bin}/minutelint ci.yml", 1)
  end
end
