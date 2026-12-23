# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Fixed
- Clear `\g_tlt_rows_spans_prop` with `\prop_gclear:N` and `\g_tlt_multirows_heights_clist` with `\clist_gclear:N` in `\tlt_init_table:n` (fixes `expl3` `prop` type error in current LaTeX).
- Use local assignments (`\bool_set:Nn`, `\clist_push:NV`) for local scratch variables in `\mark_new_topic:nn` and `\CLINE_split:n` (fixes issue 18).
- Clear `\g_tlt_topics_stack_seq` and `\g_tlt_loaded_data_prop` in `\tlt_init_table:n` so state does not leak across multiple tables.
- Move `\PassOptionsToPackage{longtable}{multirow}` before `\RequirePackage{multirow}` so `multirow` receives the `longtable` option.
- Read `LT@tables` with `\value{LT@tables}` instead of `\int_set_eq:NN \l_tmpa_int \theLT@tables`.
- Loop up to `\g_tlt_col_tot_int` instead of `\g_tlt_col_idx_int` in `\tlt_compute_data:` so trailing columns are not dropped when the last row ends early.
- Test key membership with `\prop_get:NnNTF` in `\tlt_set_topic:nn` so `\Topic[]` works on an uninitialized column.
- Insert `\leavevmode` before `\zref@labelbyprops` in `\TopicLine` to preserve the baseline of `p{}` first columns, and document that `\TopicLine` is required on every body row for page-break handling (and cannot immediately precede `\multicolumn` in column 1).
- Accept `longtable`'s optional `[c]`/`[l]`/`[r]` alignment argument in `topiclongtable`.
- Suppress the stray `\cline` above row 1 on the first pass, and emit separate `\cline` ranges per contiguous run of non-merged columns so rules do not cut through merged topic cells when a non-topic column is to their left.
- Build the manual from a clean checkout with the `.sty` of the same checkout.
- Fix typos in `topiclongtable-doc.tex` (`\TopicSetWidth` syntax command name and 4-column specs in 3-column verbatim examples).

- Set a topic cell of one row that has `width = column` without `\multirow`, so that its row grows to the height of wrapped text.

### Added
- `\TopicSetup{...}` sets `continued`, `vertical`, `width`, `rules`, `rule-space`, `keep-groups` and `keep-groups-min-fill`. `rules = topic` draws rules between topic groups only, and `rules = none` draws none.
- `\TopicGroupBreak{rows}{level}` marks the start of a topic group, so that page breaks fall between groups where they can.
- Outer topics can be headings, rows over the whole width of the table that repeat on the pages their group continues onto, instead of columns: `headings=n` in `\TopicSetup` for the outermost `n`, or `headings=auto` for as many as a table needs to fit the line. A table narrower than its headings is widened, up to the line. `\TopicHeading`, `\TopicCells`, `\TopicHeaderCells` and `\TopicColumn` write such a table.
- The `topiclongtable*` environment holds a `longtable` written inside it, for tools such as Quarto that look for `\begin{longtable}`.
- Test documents in `tests/`, run with `make test`.

### Changed
- Keep table data in the `.aux` file instead of `<jobname>.tlt`. `latexmk` and similar tools now rerun LaTeX when the data change, and remove the data with the other auxiliary files. Old `.tlt` files are not read and can be deleted.
- Settings are local to the group they are made in. They were global.
- Warn `Rerun to get topic tables right.` when table data changed (issue 15).
- Replace no-op `\expandafter` before `\zref@extract` and `\zref@labelbyprops` with `\exp_args:NV`.
- Remove unused, broken helpers (`\is_last_row_of_page:n`, `\is_first_row_of_page:n`, and `:V` variants) and the duplicated `\prop_get:NVNTF` lookup in `\mark_old_topic:`.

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
