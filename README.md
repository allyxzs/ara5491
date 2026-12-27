# 👵 ARA 5491 · Organizer · Grandparents & Grandkids

[![CI](https://github.com/allyxzs/ara5491/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5491/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5491/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5491/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5491/)

## About
A local-first, trilingual family agent for **Grandparents & Grandkids** in the **Organizer** role. Organize guests, RSVPs, tables and responsibilities.

- 👵 Grandparents & Grandkids goals
- 👵 Grandparents & Grandkids kit
- 👵 Grandparents & Grandkids calendar
- 👵 Grandparents & Grandkids favorites

## Screenshot
![ARA 5491 screenshot](docs/screenshot.png)

## Demo
![ARA 5491 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. No child data ever leaves this device; educational content following child-safety guidance.

## Development
Crystal is the primary language: the tested core lives in `src/ara5491.cr` with specs in `spec/ara5491_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
