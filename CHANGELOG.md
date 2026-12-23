# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [10.0.11] - 2026-12-23

### Changed

- Base image updated to `bfren/nginx` [9.1.4](https://github.com/bfren/docker-nginx/blob/v9.1.4/CHANGELOG.md), which
  includes `tzdata`, so setting `BF_TZ` no longer needs network access when the container starts. The nginx and PHP
  versions are unchanged.
- The PHP configuration comes from `bfren/php` 4.0.10, which is unchanged from 4.0.9.

## [10.0.10] - 2026-12-21

### Changed

- PHP 8.3, 8.4 and 8.5 move from Alpine 3.24 to 3.25, which has the PHP releases below. PHP 8.2 stays on Alpine 3.22.
- The PHP configuration comes from `bfren/php` 4.0.9, which is unchanged from 4.0.8.

### Fixed

- The hourly clean-up of old sessions failed with a PHP syntax error, so it never removed any.

### Security

- PHP updated to [8.3.38](https://www.php.net/ChangeLog-8.php#8.3.38),
  [8.4.29](https://www.php.net/ChangeLog-8.php#8.4.29) and [8.5.14](https://www.php.net/ChangeLog-8.php#8.5.14), which
  each fix 15 vulnerabilities.
- The PHP 8.2 images still have PHP 8.2.35, without the 12 security fixes in 8.2.36 or the 15 in 8.2.37 - when this
  version was released, Alpine 3.22 had neither. Use PHP 8.3 or later to get them. PHP 8.2 security support ends on
  2026-12-31.
- Base image updated to `bfren/nginx` [9.1.3](https://github.com/bfren/docker-nginx/blob/v9.1.3/CHANGELOG.md), which
  stops anything running as `www`, such as a vulnerable PHP application, from using nginx to become root in the
  container. `/etc/nginx` now belongs to `root:www`, so anything of yours that changes it as `www` must do it as root.
  It also moves to Nushell 0.118.0 - your own Nushell scripts may need changes.

## [10.0.9] - 2026-12-16

### Changed

- The PHP configuration comes from `bfren/php` 4.0.8, which is unchanged from 4.0.7.

### Security

- Base image updated to `bfren/nginx` [9.1.2](https://github.com/bfren/docker-nginx/blob/v9.1.2/CHANGELOG.md), which
  updates nginx to 1.30.9 for PHP 8.3, 8.4 and 8.5 (Alpine 3.24), fixing six vulnerabilities. It also fixes a
  use-after-free in BusyBox `awk` (CVE-2026-38753) in every image.
- PHP 8.2 (Alpine 3.22) stays on nginx 1.28.3, with a newer build that fixes CVE-2026-132779. When this version was
  released, Alpine had not added the fixes in nginx 1.30.9 to its nginx package for Alpine 3.22 - use PHP 8.3 or later
  to get them.

## [10.0.8] - 2026-12-09

### Changed

- Base image updated to `bfren/nginx` [9.1.1](https://github.com/bfren/docker-nginx/blob/v9.1.1/CHANGELOG.md). Its fix is
  for the Alpine 3.25 edition, which these images don't use, so they are otherwise unchanged.

## [10.0.7] - 2026-12-06

### Changed

- Base image updated to `bfren/nginx` [9.1.0](https://github.com/bfren/docker-nginx/blob/v9.1.0/CHANGELOG.md), which
  moves to `bfren/alpine-s6` 7.1.0. Each PHP version stays on the same Alpine and nginx versions.
- The PHP configuration comes from `bfren/php` 4.0.7, which is unchanged from 4.0.5.

## [10.0.6] - 2026-12-03

### Changed

- Base image updated to `bfren/nginx` [9.0.5](https://github.com/bfren/docker-nginx/blob/v9.0.5/CHANGELOG.md), which
  updates nginx to 1.30.8 for PHP 8.3, 8.4 and 8.5 (Alpine 3.24). PHP 8.2 (Alpine 3.22) stays on nginx 1.28.3.
- The PHP configuration comes from `bfren/php` 4.0.5, which is unchanged from 4.0.4.

## [10.0.5] - 2026-11-25

### Added

- `docker-compose.yml` - the Quickstart example as a file you can copy.

### Changed

- Base image updated to `bfren/nginx` 9.0.4, which installs the newest build of the pinned nginx version if an
  architecture is missing the pinned build, and moves to `bfren/alpine-s6` 7.0.3 - see the
  [nginx changelog](https://github.com/bfren/docker-nginx/blob/main/CHANGELOG.md).
- Uses the `bfren/php` 4.0.4 overlay - see the [PHP changelog](https://github.com/bfren/docker-php/blob/main/CHANGELOG.md).

### Fixed

- README: the "Building on this image" Dockerfile was missing the `BF_IMAGE` and `BF_VERSION` build arguments,
  so `bf-install` failed when you followed it.
- README: step-by-step instructions for changing `php.ini` and PHP-FPM settings, including where to mount the file.

## [10.0.4] - 2026-11-20

### Changed

- PHP updated to 8.3.37, 8.4.28 and 8.5.13, using the `bfren/php` 4.0.3 overlay - see the
  [PHP changelog](https://github.com/bfren/docker-php/blob/main/CHANGELOG.md).

## [10.0.3] - 2026-11-18

### Changed

- Base image updated to `bfren/nginx` 9.0.3, which updates nginx to 1.30.7 - see the
  [Nginx changelog](https://github.com/bfren/docker-nginx/blob/main/CHANGELOG.md).

## [10.0.2] - 2026-11-10

### Changed

- Base image updated to `bfren/nginx` 9.0.2, which moves to `bfren/alpine-s6` 7.0.2 and Nushell 0.117.0 - your own
  Nushell scripts may need changes - see the
  [Nginx changelog](https://github.com/bfren/docker-nginx/blob/main/CHANGELOG.md).
- The PHP overlay is updated to `bfren/php` 4.0.2, which makes no changes to the overlay - see the
  [PHP changelog](https://github.com/bfren/docker-php/blob/main/CHANGELOG.md).

## [10.0.1] - 2026-11-06

### Changed

- Base image updated to `bfren/nginx` 9.0.1, which moves to Alpine 3.22.8 and 3.24.4 (with security fixes) and
  rebuilds BusyBox, figlet and Nushell - see the
  [Nginx changelog](https://github.com/bfren/docker-nginx/blob/main/CHANGELOG.md).
- The PHP overlay is updated to `bfren/php` 4.0.1, which makes no changes to the overlay - see the
  [PHP changelog](https://github.com/bfren/docker-php/blob/main/CHANGELOG.md).

## [10.0.0] - 2026-11-05

### Changed

- **Breaking:** base image updated to `bfren/nginx` 9.0.0 - see the
  [Nginx changelog](https://github.com/bfren/docker-nginx/blob/main/CHANGELOG.md).
  `bf env set` must now run as root.
- Images are built and published by the shared `bfren/docker` build workflow (`build.yml`), replacing the separate
  `dev.yml` and `publish.yml` workflows.

[10.0.11]: https://github.com/bfren/docker-nginx-php/compare/v10.0.10...v10.0.11
[10.0.10]: https://github.com/bfren/docker-nginx-php/compare/v10.0.9...v10.0.10
[10.0.9]: https://github.com/bfren/docker-nginx-php/compare/v10.0.8...v10.0.9
[10.0.8]: https://github.com/bfren/docker-nginx-php/compare/v10.0.7...v10.0.8
[10.0.7]: https://github.com/bfren/docker-nginx-php/compare/v10.0.6...v10.0.7
[10.0.6]: https://github.com/bfren/docker-nginx-php/compare/v10.0.5...v10.0.6
[10.0.5]: https://github.com/bfren/docker-nginx-php/compare/v10.0.4...v10.0.5
[10.0.4]: https://github.com/bfren/docker-nginx-php/compare/v10.0.3...v10.0.4
[10.0.3]: https://github.com/bfren/docker-nginx-php/compare/v10.0.2...v10.0.3
[10.0.2]: https://github.com/bfren/docker-nginx-php/compare/v10.0.1...v10.0.2
[10.0.1]: https://github.com/bfren/docker-nginx-php/compare/v10.0.0...v10.0.1
[10.0.0]: https://github.com/bfren/docker-nginx-php/compare/v9.1.1...v10.0.0
