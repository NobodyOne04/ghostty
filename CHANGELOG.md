# Changelog

## Unreleased

### Added
- README, CLAUDE.md, changelog and ADRs: what the config does and why
- `status.sh`: shows if the installed config differs from the repo or is overridden

### Changed
- Scrollback is set as `scrollback-limit-bytes` and documented as 100 MB per tab or split, not 100M lines
- ADR 0003 matches the config: private titles, close confirmation, desktop notifications

### Fixed
- Tab titles no longer show commands and their arguments
- Closing a tab or split with a running job asks first
- A long command finishing in a background window sends a desktop notification, not only a bell
