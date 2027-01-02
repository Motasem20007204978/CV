# Rawdat Al-Mutoon (in development)

> An offline-first Android app for reading Islamic texts and listening to audio lessons. Built by directing AI coding tools and reviewing their output. **Not yet released.**

![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?style=flat-square)
![Status](https://img.shields.io/badge/status-in%20development-orange?style=flat-square)

| | |
|---|---|
| **Role** | System designer and mobile developer (AI-directed) |
| **Stack** | Flutter, Dart, Android, existing Django REST API, Ed25519, GitHub Actions, AWS S3, MkDocs |

## Problem

Students need the texts offline with audio for each chapter, and a religious text must not reach their phones unreviewed or altered.

## Design decisions

- **Offline-first architecture:** texts and fonts ship inside the APK, while audio downloads and text updates live in app storage. The app uses an existing Django REST API with no server changes.
- **Signed content updates:** an **Ed25519**-signed manifest with per-file size and **SHA-256** checks, written to a temporary file and then renamed, so altered or forged files are rejected. Implemented and unit-tested, not yet enabled.
- **Manual publishing of texts**, so scholars approve changes before release, instead of publishing on merge. A risk register ranks open failure points by impact.
- **CI:** GitHub Actions workflows for checks, release APK builds with optional signing, and an emulator demo against a mock server. AWS S3 publishing is prepared but not yet in use.

## Bugs and issues solved

| Symptom | Cause | Fix |
|---|---|---|
| Before release: any push to `main` changing the texts would have published them to every phone | Publishing ran on merge | Publishing is a manual run on `main`, after review |

## Concept design

![Concept design with placeholder text](images/concept.png)

An illustration of the idea, **not screenshots of the app**. All text on the screens is placeholder text; the app is still in development.

[← All projects](../README.md)
