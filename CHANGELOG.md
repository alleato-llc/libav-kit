# Changelog

## [0.1.1](https://github.com/alleato-llc/libav-kit/compare/v0.1.0...v0.1.1) (2026-12-29)


### Features

* add a landing page ([694cf4c](https://github.com/alleato-llc/libav-kit/commit/694cf4ced5e812166a24afefc32fe6121b1ef574))
* add EncodingProfile model ([a2b297a](https://github.com/alleato-llc/libav-kit/commit/a2b297a67acb428fd2c1a8d53f7d92ffc9b15730))
* add raw encoding from programmatic float samples ([8923285](https://github.com/alleato-llc/libav-kit/commit/892328564aeee5c534def52372adc564d223d874))
* add TUI mode with library browser, visualizers, and search ([c0d6276](https://github.com/alleato-llc/libav-kit/commit/c0d6276d8b9cc6e9113a15c5b947d8964dc020c6))
* **decoder:** add opt-in I/O timeout to bound blocking reads ([0454d93](https://github.com/alleato-llc/libav-kit/commit/0454d93ccd831be19609b62066f9c012e04932dc))
* decouple audio pipeline from AVFoundation via callback-based decode ([63fdbb1](https://github.com/alleato-llc/libav-kit/commit/63fdbb187d0d63bae7bdc93022902a1aff42cd25))
* initial libav-kit extraction from Armonica ([c418f4f](https://github.com/alleato-llc/libav-kit/commit/c418f4f108c3135770c2a6547252a88f3b2bf3f6))
* remove FFmpeg prefix from public types and add libav-play CLI demo ([e8ad80b](https://github.com/alleato-llc/libav-kit/commit/e8ad80bad583b057d9365eb8612e094a8d94ea5b))


### Bug Fixes

* build with FFmpeg 9 ([c2af112](https://github.com/alleato-llc/libav-kit/commit/c2af11224cfde45c51a35b6387f37bc880813dbd))
* drain codec at EOF and discard resampler state on seek ([0689476](https://github.com/alleato-llc/libav-kit/commit/0689476e92f354a68a4c945fbd4717f2710fc7be))
* play on after a seek while paused, or after a stop ([91d08a7](https://github.com/alleato-llc/libav-kit/commit/91d08a755134bc1fbe58debce0353dc8007a0fb2))
* stop an unconfigured decoder writing past its buffers ([920ffbd](https://github.com/alleato-llc/libav-kit/commit/920ffbd515b139aa522a2d572c88b5f05634d059))
* unify libav-play output between modes and fix progress display ([9cdc85d](https://github.com/alleato-llc/libav-kit/commit/9cdc85dd579505d92f3d8cf5aceb1bfd766339dd))
* use input format fallback for tag writing muxer detection ([e15e048](https://github.com/alleato-llc/libav-kit/commit/e15e048cdc70b9f1af892c973ec528b5222e5ac2))
* use timer-based progress instead of decode-loop callbacks ([9567352](https://github.com/alleato-llc/libav-kit/commit/956735281c0e0198ab6d1b8c22dbbab31e8cb488))
