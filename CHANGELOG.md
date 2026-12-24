# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Fixed
- Clear `\g_tlt_rows_spans_prop` with `\prop_gclear:N` and `\g_tlt_multirows_heights_clist` with `\clist_gclear:N` in `\tlt_init_table:n` (fixes `expl3` `prop` type error in current LaTeX).
- Use local assignments (`\bool_set:Nn`, `\clist_push:NV`) for local scratch variables in `\mark_new_topic:nn` and `\CLINE_split:n` (fixes issue 18).
- Clear `\g_tlt_topics_stack_seq` and `\g_tlt_loaded_data_prop` in `\tlt_init_table:n` so state does not leak across multiple tables.

## [1.3.2] - 2020-04-12
### Fixed
- Fix deprecation notice from `expl3` for using `\c_one`.

## [1.3.1] - 2019-07-09

## [1.3.0] - 2019-03-27

## [1.2.1] - 2018-11-06

## [1.2.0] - 2018-01-20

## [1.1.0] - 2018-01-18

## [1.0.0] - 2018-01-18

[Unreleased]: https://github.com/paolobrasolin/topiclongtable/compare/v1.3.2...HEAD
[1.3.2]: https://github.com/paolobrasolin/topiclongtable/compare/v1.3.1...v1.3.2
[1.3.1]: https://github.com/paolobrasolin/topiclongtable/compare/v1.3.0...v1.3.1
[1.3.0]: https://github.com/paolobrasolin/topiclongtable/compare/v1.2.1...v1.3.0
[1.2.1]: https://github.com/paolobrasolin/topiclongtable/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/paolobrasolin/topiclongtable/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/paolobrasolin/topiclongtable/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/paolobrasolin/topiclongtable/releases/tag/v1.0.0
