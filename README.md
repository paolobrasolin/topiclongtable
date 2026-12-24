# topiclongtable

[![release](https://img.shields.io/github/release/paolobrasolin/topiclongtable.svg?label=release)](https://github.com/paolobrasolin/topiclongtable/releases)
[![CTAN release](https://img.shields.io/ctan/v/topiclongtable.svg?label=CTAN)](https://ctan.org/pkg/topiclongtable)
![license](https://img.shields.io/badge/license-MIT-green)

This work is sponsored by Human Predictions, LLC (<http://www.humanpredictions.com>).

This work is maintained by Paolo Brasolin (<paolo.brasolin@gmail.com>).

This work is licensed under MIT License.

---

This LaTeX package extends `longtable` implementing cells that:

* merge with the one above if it has the same content,
* do not merge with the one above unless the ones on the left are merged,
* are well behaved with respect to `longtable` chunking on page breaks,
* and automatically draw the correct separation lines.

The typical use case is a table spanning multiple pages that contains a list of hierarchically organized topics (hence the package name).

---

Copyright (c) 2017-2020 Paolo Brasolin (<paolo.brasolin@gmail.com>)
