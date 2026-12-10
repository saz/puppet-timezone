# Changelog

All notable changes to this project will be documented in this file.
Each new release typically also includes the latest modulesync defaults.
These should not affect the functionality of the module.

## [v8.0.0](https://github.com/saz/puppet-timezone/tree/v8.0.0) (2026-12-10)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v7.0.0...v8.0.0)

**Breaking changes:**

- drop more EOL RedHat, Suse, Debian, FreeBSD, AIX, Ubuntu OSs [\#133](https://github.com/saz/puppet-timezone/pull/133) ([saz](https://github.com/saz))
- drop EOL RedHat, CentOS, Debian OSs [\#127](https://github.com/saz/puppet-timezone/pull/127) ([saz](https://github.com/saz))
- replace puppet requirement by openvox [\#124](https://github.com/saz/puppet-timezone/pull/124) ([saz](https://github.com/saz))

**Implemented enhancements:**

- add support for Debian 13, RedHat 10, CentOS 10 [\#134](https://github.com/saz/puppet-timezone/pull/134) ([saz](https://github.com/saz))
- add support for openvox 9 [\#128](https://github.com/saz/puppet-timezone/pull/128) ([saz](https://github.com/saz))
- allow stm/debconf \< 9.0.0 [\#126](https://github.com/saz/puppet-timezone/pull/126) ([saz](https://github.com/saz))
- Add Ubuntu 26.04 support [\#125](https://github.com/saz/puppet-timezone/pull/125) ([saz](https://github.com/saz))
- Add support for SUSE 16 [\#120](https://github.com/saz/puppet-timezone/pull/120) ([ananace](https://github.com/ananace))
- \(metadata.json\) bump stm/debconf to v7 [\#119](https://github.com/saz/puppet-timezone/pull/119) ([badenerb](https://github.com/badenerb))

**Fixed bugs:**

- fix: ignore services that are not declared [\#122](https://github.com/saz/puppet-timezone/pull/122) ([alaunay](https://github.com/alaunay))

## [v7.0.0](https://github.com/saz/puppet-timezone/tree/v7.0.0) (2024-05-22)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v6.3.0...v7.0.0)

**Closed issues:**

- stm-debconf v6.0.0 Released [\#112](https://github.com/saz/puppet-timezone/issues/112)

**Merged pull requests:**

- release: v7.0.0 [\#117](https://github.com/saz/puppet-timezone/pull/117) ([saz](https://github.com/saz))
- update supported Debian and Ubuntu OS [\#116](https://github.com/saz/puppet-timezone/pull/116) ([saz](https://github.com/saz))
- Update to module template files [\#115](https://github.com/saz/puppet-timezone/pull/115) ([saz](https://github.com/saz))
- Add support for Puppet 8 and stm-debconf 6; drop support for Puppet 6 [\#113](https://github.com/saz/puppet-timezone/pull/113) ([sagepe](https://github.com/sagepe))

## [v6.3.0](https://github.com/saz/puppet-timezone/tree/v6.3.0) (2023-05-27)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v6.2.0...v6.3.0)

**Closed issues:**

- new forge release [\#106](https://github.com/saz/puppet-timezone/issues/106)
- Module is causing systemd timedate service to restart on every run.  [\#88](https://github.com/saz/puppet-timezone/issues/88)
- Setting timezone fails in CentOS Docker [\#72](https://github.com/saz/puppet-timezone/issues/72)

**Merged pull requests:**

- prepare release v6.3.0 [\#111](https://github.com/saz/puppet-timezone/pull/111) ([saz](https://github.com/saz))
- fix: set proper resource order on timezone\_file and localtime\_file [\#110](https://github.com/saz/puppet-timezone/pull/110) ([saz](https://github.com/saz))
- Update from modulesync\_config [\#109](https://github.com/saz/puppet-timezone/pull/109) ([saz](https://github.com/saz))
- EL9 yaml file [\#108](https://github.com/saz/puppet-timezone/pull/108) ([johnwarburton](https://github.com/johnwarburton))
- Add AIX support [\#107](https://github.com/saz/puppet-timezone/pull/107) ([bhundven](https://github.com/bhundven))

## [v6.2.0](https://github.com/saz/puppet-timezone/tree/v6.2.0) (2022-07-11)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v6.1.0...v6.2.0)

**Closed issues:**

- puppet7 support [\#105](https://github.com/saz/puppet-timezone/issues/105)
- As CentOS is dead, we migrating to Rocky, we need suport for it [\#101](https://github.com/saz/puppet-timezone/issues/101)
- Support 7 [\#99](https://github.com/saz/puppet-timezone/issues/99)
- Double // in the symlink path can cause issue with JVM applications [\#95](https://github.com/saz/puppet-timezone/issues/95)

**Merged pull requests:**

- Update from saz modulesync\_config [\#104](https://github.com/saz/puppet-timezone/pull/104) ([saz](https://github.com/saz))
- Drop puppetlabs/stdlib dependency [\#103](https://github.com/saz/puppet-timezone/pull/103) ([mpdude](https://github.com/mpdude))
- Support Puppet 7 [\#100](https://github.com/saz/puppet-timezone/pull/100) ([mattock](https://github.com/mattock))

## [v6.1.0](https://github.com/saz/puppet-timezone/tree/v6.1.0) (2020-11-24)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v6.0.0...v6.1.0)

**Closed issues:**

- Request: allow latest stm/debconf  [\#96](https://github.com/saz/puppet-timezone/issues/96)

**Merged pull requests:**

- Allow stm/debconf 3.x [\#98](https://github.com/saz/puppet-timezone/pull/98) ([StudioMaX](https://github.com/StudioMaX))
- Fix // issue\#95 [\#97](https://github.com/saz/puppet-timezone/pull/97) ([jantonio85](https://github.com/jantonio85))

## [v6.0.0](https://github.com/saz/puppet-timezone/tree/v6.0.0) (2020-05-10)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.2.1...v6.0.0)

**Closed issues:**

- Update tzdata [\#89](https://github.com/saz/puppet-timezone/issues/89)
- Notify service rsyslog on CentOS because time is not adjusted for logs? [\#80](https://github.com/saz/puppet-timezone/issues/80)

**Merged pull requests:**

- Update tests [\#93](https://github.com/saz/puppet-timezone/pull/93) ([yakatz](https://github.com/yakatz))

## [v5.2.1](https://github.com/saz/puppet-timezone/tree/v5.2.1) (2020-03-13)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.2.0...v5.2.1)

## [v5.2.0](https://github.com/saz/puppet-timezone/tree/v5.2.0) (2020-03-09)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.1.1...v5.2.0)

**Closed issues:**

- Puppet 6 support [\#92](https://github.com/saz/puppet-timezone/issues/92)
- add support for stdlib \>= 6.0.0 [\#87](https://github.com/saz/puppet-timezone/issues/87)
- No version of 'saz-timezone' can satisfy all dependencies [\#86](https://github.com/saz/puppet-timezone/issues/86)
- Symbolic link /etc/localtime not managed correctly [\#85](https://github.com/saz/puppet-timezone/issues/85)
- Non idempotent on trusty64 [\#73](https://github.com/saz/puppet-timezone/issues/73)
- Verification of timezone settings [\#69](https://github.com/saz/puppet-timezone/issues/69)

**Merged pull requests:**

- Sles15 integration [\#91](https://github.com/saz/puppet-timezone/pull/91) ([XnS](https://github.com/XnS))
- Disable comments in timezone file for Gentoo [\#90](https://github.com/saz/puppet-timezone/pull/90) ([paescuj](https://github.com/paescuj))

## [v5.1.1](https://github.com/saz/puppet-timezone/tree/v5.1.1) (2019-02-15)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.1.0...v5.1.1)

**Merged pull requests:**

- Fix link management for localtime [\#79](https://github.com/saz/puppet-timezone/pull/79) ([mwhahaha](https://github.com/mwhahaha))

## [v5.1.0](https://github.com/saz/puppet-timezone/tree/v5.1.0) (2019-02-15)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.0.2...v5.1.0)

**Closed issues:**

- Update to puppetlabs-stdlib \< 6.0.0 [\#81](https://github.com/saz/puppet-timezone/issues/81)
- Include mode for /etc/localtime [\#75](https://github.com/saz/puppet-timezone/issues/75)
- no timezone\_update\_check\_cmd provied for SLES [\#74](https://github.com/saz/puppet-timezone/issues/74)
- In RHEL7/CentOS7, /etc/localtime is not a symbolic link to the corresponding file in /usr/share/zoneinfo [\#71](https://github.com/saz/puppet-timezone/issues/71)

**Merged pull requests:**

- Fix timezone management for SLES 11 and 12 [\#84](https://github.com/saz/puppet-timezone/pull/84) ([timdeluxe](https://github.com/timdeluxe))
- Update puppetlabs/stdilb [\#82](https://github.com/saz/puppet-timezone/pull/82) ([morremeyer](https://github.com/morremeyer))
- Fix /etc/localtime to be an actual symlink [\#76](https://github.com/saz/puppet-timezone/pull/76) ([EmilienM](https://github.com/EmilienM))

## [v5.0.2](https://github.com/saz/puppet-timezone/tree/v5.0.2) (2018-07-01)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.0.1...v5.0.2)

## [v5.0.1](https://github.com/saz/puppet-timezone/tree/v5.0.1) (2018-07-01)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v5.0.0...v5.0.1)

**Closed issues:**

- Nonidempotent updates [\#70](https://github.com/saz/puppet-timezone/issues/70)

## [v5.0.0](https://github.com/saz/puppet-timezone/tree/v5.0.0) (2018-06-29)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v4.1.1...v5.0.0)

**Closed issues:**

- commit b15c576b2f6e9690dac75f2d7cb89079ebeb155a broke this module [\#66](https://github.com/saz/puppet-timezone/issues/66)
- Ubuntu error - debconf-get-selections [\#63](https://github.com/saz/puppet-timezone/issues/63)
- Superfluous file data/os/RedHat/7.yaml.bak? [\#62](https://github.com/saz/puppet-timezone/issues/62)
- Support puppet 5 [\#61](https://github.com/saz/puppet-timezone/issues/61)

**Merged pull requests:**

- Aligning variable names [\#68](https://github.com/saz/puppet-timezone/pull/68) ([ggeldenhuis](https://github.com/ggeldenhuis))
- Adding support for the hwutc parameter [\#67](https://github.com/saz/puppet-timezone/pull/67) ([ggeldenhuis](https://github.com/ggeldenhuis))
- add test for puppet 5 [\#64](https://github.com/saz/puppet-timezone/pull/64) ([TheMeier](https://github.com/TheMeier))
- set timezone correctly on Redhat family version 7 and later [\#60](https://github.com/saz/puppet-timezone/pull/60) ([qs5779](https://github.com/qs5779))

## [v4.1.1](https://github.com/saz/puppet-timezone/tree/v4.1.1) (2018-01-09)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v4.1.0...v4.1.1)

## [v4.1.0](https://github.com/saz/puppet-timezone/tree/v4.1.0) (2018-01-09)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v4.0.1...v4.1.0)

**Closed issues:**

- /etc/timezone is updated on every Puppet execute on Debian [\#58](https://github.com/saz/puppet-timezone/issues/58)
- Install debconf-utils on debian [\#56](https://github.com/saz/puppet-timezone/issues/56)
- Timezones with links are broken on ubuntu 16.04 [\#55](https://github.com/saz/puppet-timezone/issues/55)
- Accidental break in `master`? [\#52](https://github.com/saz/puppet-timezone/issues/52)
- FreeBSD tries to install package tzdata. [\#51](https://github.com/saz/puppet-timezone/issues/51)

**Merged pull requests:**

- Followed links when creating timezone file. [\#57](https://github.com/saz/puppet-timezone/pull/57) ([Izzette](https://github.com/Izzette))
- Using hiera 5 for data in modules [\#54](https://github.com/saz/puppet-timezone/pull/54) ([jkroepke](https://github.com/jkroepke))
- Use debconf instead exec [\#53](https://github.com/saz/puppet-timezone/pull/53) ([jkroepke](https://github.com/jkroepke))

## [v4.0.1](https://github.com/saz/puppet-timezone/tree/v4.0.1) (2017-11-18)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v4.0.0...v4.0.1)

## [v4.0.0](https://github.com/saz/puppet-timezone/tree/v4.0.0) (2017-11-09)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.5.0...v4.0.0)

**Closed issues:**

- Debian 9 - Incompatibility [\#49](https://github.com/saz/puppet-timezone/issues/49)
- The module should move to data in modules [\#47](https://github.com/saz/puppet-timezone/issues/47)
- deprecation warnings on validate\_bool [\#46](https://github.com/saz/puppet-timezone/issues/46)
- Setting timezone =\> 'Europe/London' results in UTC [\#43](https://github.com/saz/puppet-timezone/issues/43)

**Merged pull requests:**

- Migration to Data in Modules [\#48](https://github.com/saz/puppet-timezone/pull/48) ([trevor-vaughan](https://github.com/trevor-vaughan))
- Remove deprecation and make puppet 4 \(only\) compliant [\#45](https://github.com/saz/puppet-timezone/pull/45) ([hajee](https://github.com/hajee))

## [v3.5.0](https://github.com/saz/puppet-timezone/tree/v3.5.0) (2017-06-24)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.4.0...v3.5.0)

**Closed issues:**

- Out-of-the box  I got validate\_bool unknown [\#42](https://github.com/saz/puppet-timezone/issues/42)

## [v3.4.0](https://github.com/saz/puppet-timezone/tree/v3.4.0) (2017-01-07)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.3.0...v3.4.0)

**Fixed bugs:**

- hwutc should be a string, but docs do not specify, and puppet returns error. [\#29](https://github.com/saz/puppet-timezone/issues/29)

**Closed issues:**

- Bad behavior when target is symlink [\#39](https://github.com/saz/puppet-timezone/issues/39)
- Release new version to the forge [\#36](https://github.com/saz/puppet-timezone/issues/36)
- Use timedatectl for RedHat 7 [\#32](https://github.com/saz/puppet-timezone/issues/32)
- Can this module take params from an ENC? [\#31](https://github.com/saz/puppet-timezone/issues/31)
- Reopen issue \#27 [\#28](https://github.com/saz/puppet-timezone/issues/28)
- Timezone processing is triggered on every update on Debian [\#27](https://github.com/saz/puppet-timezone/issues/27)

**Merged pull requests:**

- add support for Darwin \(OSX, macOS\) [\#41](https://github.com/saz/puppet-timezone/pull/41) ([t-8ch](https://github.com/t-8ch))
- Support OpenBSD [\#40](https://github.com/saz/puppet-timezone/pull/40) ([jsleeio](https://github.com/jsleeio))
- Add Summary information [\#38](https://github.com/saz/puppet-timezone/pull/38) ([strider](https://github.com/strider))
- Replace exec with debconf resources for Debian [\#37](https://github.com/saz/puppet-timezone/pull/37) ([smoeding](https://github.com/smoeding))
- update timezone command at RedHat family [\#35](https://github.com/saz/puppet-timezone/pull/35) ([tnmt](https://github.com/tnmt))
- Resolves issues with timezone links not being honored when copied [\#34](https://github.com/saz/puppet-timezone/pull/34) ([justicel](https://github.com/justicel))
- Fixes compilation error [\#33](https://github.com/saz/puppet-timezone/pull/33) ([caarlos0](https://github.com/caarlos0))
- Fix convergence issue on Debian [\#30](https://github.com/saz/puppet-timezone/pull/30) ([mcanevet](https://github.com/mcanevet))

## [v3.3.0](https://github.com/saz/puppet-timezone/tree/v3.3.0) (2015-05-10)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.2.0...v3.3.0)

**Closed issues:**

- Unable to install with librarian-puppet [\#26](https://github.com/saz/puppet-timezone/issues/26)
- Unknown function validate\_bool  [\#25](https://github.com/saz/puppet-timezone/issues/25)
- Error when filebucketing /etc/localtime [\#24](https://github.com/saz/puppet-timezone/issues/24)
- Timezone keeps updating on Debian [\#22](https://github.com/saz/puppet-timezone/issues/22)

**Merged pull requests:**

- Make comment in timezone file conditional [\#23](https://github.com/saz/puppet-timezone/pull/23) ([sbakker](https://github.com/sbakker))

## [v3.2.0](https://github.com/saz/puppet-timezone/tree/v3.2.0) (2015-03-29)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.1.1...v3.2.0)

**Closed issues:**

- Comment that file is managed by Puppet [\#14](https://github.com/saz/puppet-timezone/issues/14)
- timezone update [\#12](https://github.com/saz/puppet-timezone/issues/12)

**Merged pull requests:**

- Add FreeBSD support [\#19](https://github.com/saz/puppet-timezone/pull/19) ([blake](https://github.com/blake))
- Added UTC parameter to /etc/sysconfig/clock [\#18](https://github.com/saz/puppet-timezone/pull/18) ([gerapeldoorn](https://github.com/gerapeldoorn))
- add managed by puppet comment in templates [\#17](https://github.com/saz/puppet-timezone/pull/17) ([jlambert121](https://github.com/jlambert121))
- RHEL7-based systems don't use /etc/sysconfig/clock [\#16](https://github.com/saz/puppet-timezone/pull/16) ([jlambert121](https://github.com/jlambert121))
- Added refresh command if the timezone change after boot [\#13](https://github.com/saz/puppet-timezone/pull/13) ([dgolja](https://github.com/dgolja))

## [v3.1.1](https://github.com/saz/puppet-timezone/tree/v3.1.1) (2014-09-22)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.1.0...v3.1.1)

**Closed issues:**

- Hanging symlink on forge module [\#11](https://github.com/saz/puppet-timezone/issues/11)

## [v3.1.0](https://github.com/saz/puppet-timezone/tree/v3.1.0) (2014-09-14)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v3.0.1...v3.1.0)

**Merged pull requests:**

- Fix spec dependency [\#10](https://github.com/saz/puppet-timezone/pull/10) ([lmello](https://github.com/lmello))
- fix suse support [\#9](https://github.com/saz/puppet-timezone/pull/9) ([t-8ch](https://github.com/t-8ch))
- Add support to SLES [\#8](https://github.com/saz/puppet-timezone/pull/8) ([cataphract](https://github.com/cataphract))

## [v3.0.1](https://github.com/saz/puppet-timezone/tree/v3.0.1) (2014-04-25)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v2.0.0...v3.0.1)

**Merged pull requests:**

- Manage correct timezone file for EL and rspec-puppet refactor [\#5](https://github.com/saz/puppet-timezone/pull/5) ([treydock](https://github.com/treydock))

## [v2.0.0](https://github.com/saz/puppet-timezone/tree/v2.0.0) (2014-01-22)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v1.2.0...v2.0.0)

## [v1.2.0](https://github.com/saz/puppet-timezone/tree/v1.2.0) (2013-11-24)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/v1.1.0...v1.2.0)

**Merged pull requests:**

- Added OracleLinux to the list of supported Operating Systems [\#4](https://github.com/saz/puppet-timezone/pull/4) ([mklauber](https://github.com/mklauber))
- puppet-timezone: Added support for CentOS and AWS Linux. [\#3](https://github.com/saz/puppet-timezone/pull/3) ([proletaryo](https://github.com/proletaryo))
- Add support for Gentoo Linux [\#2](https://github.com/saz/puppet-timezone/pull/2) ([Flameeyes](https://github.com/Flameeyes))

## [v1.1.0](https://github.com/saz/puppet-timezone/tree/v1.1.0) (2012-01-10)

[Full Changelog](https://github.com/saz/puppet-timezone/compare/f5046f686f9c9aee3b57d9487b78f0bc1c014719...v1.1.0)



\* *This Changelog was automatically generated by [github_changelog_generator](https://github.com/github-changelog-generator/github-changelog-generator)*
