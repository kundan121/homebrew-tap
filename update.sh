#!/bin/sh
# Rewrite Formula/minutelint.rb for a release, using its checksums.txt.
# Usage, from the repo root:
#   docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/src" -w /src curlimages/curl sh update.sh 0.1.1
set -eu

version="${1:?usage: update.sh <version>, for example 0.1.1}"
base="https://github.com/kundan121/minutelint/releases/download/v$version"
sums=$(curl -fsSL "$base/checksums.txt")

sum() {
	s=$(printf '%s\n' "$sums" | awk -v f="minutelint_${version}_$1.tar.gz" '$2 == f {print $1}')
	[ -n "$s" ] || { echo "no checksum for $1" >&2; exit 1; }
	echo "$s"
}

darwin_arm64=$(sum darwin_arm64)
darwin_amd64=$(sum darwin_amd64)
linux_arm64=$(sum linux_arm64)
linux_amd64=$(sum linux_amd64)

mkdir -p Formula
cat >Formula/minutelint.rb <<EOF
class Minutelint < Formula
  desc "Find the GitHub Actions minutes your workflows waste"
  homepage "https://github.com/kundan121/minutelint"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/minutelint_${version}_darwin_arm64.tar.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$base/minutelint_${version}_darwin_amd64.tar.gz"
      sha256 "$darwin_amd64"
    end
  end

  on_linux do
    on_arm do
      url "$base/minutelint_${version}_linux_arm64.tar.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$base/minutelint_${version}_linux_amd64.tar.gz"
      sha256 "$linux_amd64"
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
EOF
