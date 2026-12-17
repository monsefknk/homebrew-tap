# Contributing

Thanks for helping. This tap holds Homebrew formulae for the command-line tools in
[monsefknk's repositories](https://github.com/monsefknk). Bugs in a tool itself belong in that tool's
repository; problems installing it belong here.

## Updating a formula after a release

```bash
scripts/bump.sh Juice        # points Formula/juice.rb at the latest Juice release
brew style Formula/juice.rb
```

The script sets `url`, `version` and `sha256` from the release's `<name>-macos-universal.tar.gz`.

## Adding a formula

Copy an existing one: the formula downloads the universal binary from the tool's release, installs
it into `bin`, and its test runs `--version`.

## Checks

CI taps this repository on a clean macOS runner, then installs and tests every formula, on every push
and once a week. Please make sure `brew style Formula/*.rb` passes before you open a pull request.
