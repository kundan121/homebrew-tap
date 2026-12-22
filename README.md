# homebrew-tap

Homebrew formulae for my tools.

```
brew install kundan121/tap/minutelint
```

[minutelint](https://github.com/kundan121/minutelint) finds the GitHub Actions minutes your workflows waste.

To update a formula after a release:

```
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/src" -w /src curlimages/curl sh update.sh 0.1.1
```

MIT licence.
