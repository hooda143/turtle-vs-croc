# Turtle vs Croc

**Status:** Live on Google Play · [Get it on Google Play](https://play.google.com/store/apps/details?id=com.cirzio.turtlevscroc)

A mobile game: a baby sea turtle races to the ocean across eight beaches while a crocodile closes in.

<img src="images/turtle-feature.webp" alt="Play Store feature graphic" width="49%">
<img src="images/turtle-gameplay.webp" alt="Gameplay" width="49%">

## What it does

- Touch, tap or tilt steering
- Eight levels with power-ups and progression
- Works offline
- Child-safe AdMob ads
- Art direction, animation and store graphics done in-house
- Published on Google Play with store listing and privacy policy

## Tech stack

Flutter, Flame, AdMob, Google Play Console

## Architecture

```
Flutter app
 ├─ Flame game loop: turtle, crocodile, obstacles, power-ups
 ├─ Steering: tap / drag / tilt (accelerometer)
 ├─ Levels and progression (saved locally)
 └─ Audio, settings, AdMob banner
```

## Code samples

- `steering.dart`: three control modes behind one interface, with a dead zone for tilt and switching without a jump.

## My role

Designed and built end to end: requirements, architecture, backend, frontend, deployment and maintenance. I use AI coding agents (Claude, Codex) for speed and own the review and testing.

## Source code

The full source code is private. This repository shows what the project does, how it is built, and a few representative code samples.
A code walkthrough or temporary read access is available on request.

**Contact:** Virender Hooda · ilovevics143@gmail.com · [Portfolio](https://virender-portfolio.pages.dev) · [All projects](https://github.com/hooda143)

© Virender Hooda. All rights reserved. The code samples are shared for review only.
