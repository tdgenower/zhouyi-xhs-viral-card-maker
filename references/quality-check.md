# Quality Check

Before final response, verify:

- New output folder is named `{卦名}-爆款修改版`.
- Original source files are untouched.
- HTML+CSS pair exists.
- Single HTML exists.
- PNG folder exists.
- PNG count matches page count, usually 7.
- Scale 4 PNG dimensions are `4320 x 5760`.
- Right and bottom edge are not pure-white export borders.
- At least one early PNG and one late PNG are opened or otherwise inspected when practical.

For batch output:

- Create a manifest in the parent folder, e.g. `32-64卦爆款修改版-输出清单.tsv`.
- Record skipped folders and the reason.
- Do not silently skip duplicate or incomplete directories.
