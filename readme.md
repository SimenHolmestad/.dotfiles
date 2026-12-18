# Dotfiles
Dotfiles for Mac. Basert på [dotbot bootstrapper](https://github.com/anishathalye/dotbot).

# Oppsett
På en ny mac, kjør først

``` sh
xcode-select --install
```

For å få git og lignende

## Github-autentisering
Følg [denne guiden](https://docs.github.com/en/github/authenticating-to-github/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

Lag en SSH-nøkkel lokalt med:

``` sh
ssh-keygen -f ~/.ssh/github_rsa
```

Kopier til clipboard ved å kjøre:

``` sh
cat ~/.ssh/github_rsa.pub| pbcopy
```

Til slutt, last opp nøkkelen til: https://github.com/settings/keys

## Klon ned dette repoet
Etter at Git er konfigurert riktig, klon dette repoet ved å kjøre

``` sh
git clone git@github.com:SimenHolmestad/.dotfiles.git
```

## Installering av dotfiles
For å installere dotfilene, kjør fra `.dotfiles`-mappen:
``` sh
sh install
```

Dette kan ta litt tid.

# Mer ting som ikke lot seg automatisere
## Konfigurer Rectangle
Åpne Rectangle-appen og importer [json-filen med Rectangle-preferanser](rectangle_preferences.json).
## Sett opp Vim-keybindings i Intellij
Sørg for at [ideavim](https://plugins.jetbrains.com/plugin/164-ideavim/), [ideavim-easymotion](https://plugins.jetbrains.com/plugin/13360-ideavim-easymotion) og [AceJump](https://plugins.jetbrains.com/plugin/7086-acejump) er installert.
## Installer Adobepakken
