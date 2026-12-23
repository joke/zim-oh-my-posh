# Changelog

## [2.0.0](https://github.com/joke/zim-oh-my-posh/compare/v1.0.1...v2.0.0) (2026-12-23)


### ⚠ BREAKING CHANGES

* the module now loads only if the tool is on PATH when the shell starts. Setups that rely on asdf with direnv, without asdf shims on PATH, no longer get completions or init scripts.

### Features

* remove the asdf fallback ([ca881b5](https://github.com/joke/zim-oh-my-posh/commit/ca881b56547dc9fd79ec812dd04a2d4d59d5b336))


### Bug Fixes

* regenerate cached files reliably ([538abd3](https://github.com/joke/zim-oh-my-posh/commit/538abd36c96285bb21aba28096b89b1fb23d348a))
* skip dotfiles in the zsh hooks ([4ec876f](https://github.com/joke/zim-oh-my-posh/commit/4ec876f4a77c43fda542c289223c24d333466ee6))

## [1.0.1](https://github.com/joke/zim-oh-my-posh/compare/v1.0.0...v1.0.1) (2025-05-17)


### Bug Fixes

* removed starship remnants ([7641987](https://github.com/joke/zim-oh-my-posh/commit/7641987722be91b4280ed90d1f9faa98ee0dbc57))

## 1.0.0 (2025-05-17)


### ⚠ BREAKING CHANGES

* initial release

### Features

* initial release ([1d33432](https://github.com/joke/zim-oh-my-posh/commit/1d334324082d34312ba62750bf54c7aa35565fbe))

## [1.2.0](https://github.com/joke/zim-oh-my-posh/compare/v1.1.1...v1.2.0) (2022-09-17)


### Features

* check dumpfile after completion update ([3ada6b6](https://github.com/joke/zim-oh-my-posh/commit/3ada6b6f67250a3f3187e772b43778afdf5722b3))

### [1.1.1](https://github.com/joke/zim-oh-my-posh/compare/v1.1.0...v1.1.1) (2022-09-16)


### Bug Fixes

* asdf handling ([818d3d8](https://github.com/joke/zim-oh-my-posh/commit/818d3d808977a665185c7235a558c176231c4531))
* init sourcing ([f4a1c7d](https://github.com/joke/zim-oh-my-posh/commit/f4a1c7df75a05b9a7e381513fa7c9e69d6c95153))

## [1.1.0](https://github.com/joke/zim-oh-my-posh/compare/v1.0.0...v1.1.0) (2022-09-15)


### Features

* improve loading and completions ([5a3816d](https://github.com/joke/zim-oh-my-posh/commit/5a3816d96d416c28537d3708aa3d12644caeac8b))


### Bug Fixes

* added functions directory ([50791b1](https://github.com/joke/zim-oh-my-posh/commit/50791b14755ed5d5e08b95f09a5028d30b64e76a))
* init source command args ([42d0d64](https://github.com/joke/zim-oh-my-posh/commit/42d0d6489b75e1c3502beec2ece83dc33917ffcc))

## 1.0.0 (2022-04-02)


### Miscellaneous Chores

* release 1.0.0 ([8f52bbc](https://github.com/joke/zim-oh-my-posh/commit/8f52bbcfe69a6c74d6482ca3fab98c3327d95d01))
