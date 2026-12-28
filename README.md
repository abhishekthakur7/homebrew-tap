# Abhishekthakur7 Tap

## How do I install packages?

`brew install abhishekthakur7/tap/<package>`

You can also run `brew tap abhishekthakur7/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "abhishekthakur7/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
