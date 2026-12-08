# Changelog

<!-- Format guidelines: https://keepachangelog.com/en/1.1.0/#how -->

## Unreleased

<!--
When you make changes without bumping the version right away, document them here.
If that's not something you ever plan to do, consider removing this section.
-->

*Nothing yet.*

## 0.4.4

### Fixed

- Report an error when the Unicode scanner exits with status 1 without raw findings,
  preventing missing or invalid configuration from being reported as a successful scan.

## 0.4.3

### Changed

- Read the default KFP URL from the `konflux-info/cluster-config` ConfigMap.

## 0.4.2

### Added

- Added opt-in scanning of files fetched from raw OCI artifacts and matching titled ModelCar image layers.

## 0.4.1

### Fixed

- Added the missing migration that removes the obsolete `CACHI2_ARTIFACT` parameter
  from user pipelines. The parameter was dropped from the task definition in an
  earlier release, but pipelines kept passing it.

## 0.4.0

### Added

- Started tracking changes in this file.
