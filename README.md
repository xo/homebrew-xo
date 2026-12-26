# About homebrew-xo

Provides Homebrew formulas for [dbtpl](https://github.com/xo/dbtpl),
[usql](https://github.com/xo/usql), [iv](https://github.com/xo/iv),
[hail](https://github.com/xo/hail), [zuzu](https://github.com/xo/zuzu) and
[transit](https://github.com/xo/transit).

## Installing

Install and use in the normal way with Homebrew:

```sh
# add tap
$ brew tap xo/xo

# install dbtpl
$ brew install dbtpl

# install usql
$ brew install usql

# install iv
$ brew install iv

# install hail
$ brew install hail

# install zuzu
$ brew install zuzu

# install transit
$ brew install transit
```

### usql and ODBC

[usql](https://github.com/xo/usql) has every driver that a release has, the
drivers for Oracle and ODBC too, so its formula has no options. To open a
database through ODBC, install an ODBC driver manager:

```sh
$ brew install unixodbc
```

### dbtpl replaces xo

[dbtpl](https://github.com/xo/dbtpl) is the successor of `xo`, and its
formula replaces the `xo` formula. `brew upgrade` replaces an installed `xo`
with `dbtpl`, and `brew install xo` installs `dbtpl`. The command is now
`dbtpl`, not `xo`.

## Upgrading

Upgrade in the usual way with Homebrew:

```sh
# upgrade formulae
$ brew upgrade

# upgrade dbtpl
$ brew upgrade dbtpl

# upgrade usql
$ brew upgrade usql

# upgrade iv
$ brew upgrade iv

# upgrade hail
$ brew upgrade hail

# upgrade zuzu
$ brew upgrade zuzu

# upgrade transit
$ brew upgrade transit
```

## Uninstalling

Uninstall in the usual way with Homebrew:

```sh
# uninstall dbtpl
$ brew uninstall dbtpl

# uninstall usql
$ brew uninstall usql

# uninstall iv
$ brew uninstall iv

# uninstall hail
$ brew uninstall hail

# uninstall zuzu
$ brew uninstall zuzu

# uninstall transit
$ brew uninstall transit

# remove tap
$ brew untap xo/xo
```
