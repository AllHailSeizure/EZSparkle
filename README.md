# EZSparkle

Pixelorama plugin that fills a flat-colored region with a seeded sparkle pattern.

This is an initial split from EasyTools. Pixelorama 1.2.4 compatibility and interactive behavior still need verification.

## Releasing

In GitHub, open **Actions → Release → Run workflow**, choose the repository's default branch, and enter a version tag such as `v0.1`. The workflow requires passing CI for that commit, builds the ZIP and PCK, creates the tag, and publishes both packages with their SHA-256 checksums. Use the PCK and its checksum for the Pixelorama Extension Explorer catalog.
