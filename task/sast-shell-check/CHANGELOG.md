# Changelog

<!-- Format guidelines: https://keepachangelog.com/en/1.1.0/#how -->

## Unreleased

<!--
When you make changes without bumping the version right away, document them here.
If that's not something you ever plan to do, consider removing this section.
-->

*Nothing yet.*

## 0.1.4

### Added

- Added the optional `EXCLUDE_DIRS` parameter to leave directories out of the scan.

## 0.1.3

### Changed

- Read the default KFP URL from the `konflux-info/cluster-config` ConfigMap.

## 0.1.2

### Changed

- Version bump to release the Trusted Artifacts variants.

## 0.1.1

### Changed

- Version bump only, the task itself is unchanged. The Trusted Artifacts variants
  move to the same version to ship a migration that removes the obsolete
  `CACHI2_ARTIFACT` parameter from user pipelines.

## 0.1.0

### Added

- The initial version of the `sast-shell-check` task!
