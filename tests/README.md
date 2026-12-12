# Golden tests

Each folder holds only what is its own: the solution (`leap.sno`) and `expected_results.json`. The exercise's files,
`test.sno`, `lib/` and `.meta/config.json`, are in `.exercises/leap/`, once. `bin/run-tests.sh` copies them into
`/tmp`, puts the folder's files over them (so a folder can override one), runs the runner there as Exercism would, and
compares the `results.json` it writes into the folder with `expected_results.json`, byte for byte, after replacing the
`/tmp` path with `/solution`. A folder for another exercise names it in a one-line file `.exercise` and needs
`.exercises/<exercise>/`.

`.exercises/leap/` is a copy of the track's `snobol4/exercises/practice/leap/` (`test.sno`, `lib/`,
`.meta/config.json`). When the track's `shared/lib/` or leap's `test.sno` changes, copy the new files in and rerun
`bin/run-tests.sh`.

`results.json` is one line, as `JSON_ENCODE` writes it. When a folder fails, `bin/run-tests.sh` shows the difference
with one test per line.

Written so far: `example-success/expected_results.json` (the one result the design fixes completely) and
`example-missing-solution/expected_results.json` (the skeleton already gives it). Generate the others with `bin/run.sh`
as the FAKE parts of `bin/run.sno` are written, and read each one before you commit it.

| Folder | Solution | Result it should give |
| --- | --- | --- |
| `example-success` | `.meta/example.sno` | `pass`; 9 tests pass |
| `example-partial-fail` | divisible by 4 only | `fail`; the 3 century tests fail |
| `example-all-fail` | `RESULT = 2` | `fail`; all 9 fail |
| `example-empty-file` | the stub | `fail`; 5 pass (a null or 0 `RESULT` equals an expected 0), 4 fail |
| `example-syntax-error` | a missing `)` | `error`; CSNOBOL4's compile message with the line in `leap.sno`, not `test.sno` (the run itself only says Error 24) |
| `example-runtime-error` | `ARRAY(-1)` for 2100 (test 5) | tests 1 to 4 pass, test 5 `error` "Erroneous prototype" at `leap.sno:4`, tests 6 to 9 run again by number and pass |
| `example-goto-end` | `:S(END)` for 1900 (test 6) | tests 1 to 5 pass, test 6 `error` (a transfer to `END` ends the test program), tests 7 to 9 run again and pass |
| `example-endless-loop` | a loop | the first test `error` after the time limit (15 s for all runs), the rest not run; this fixture takes the whole 15 s |
| `example-student-output` | prints `Checking <year>` | `pass`; each test's `output` is its own line |
| `example-long-output` | prints 750 characters per test | `pass`; each `output` cut at 500 characters, with the truncation note |
| `example-too-much-output` | prints without end | the first test `error` once the output passes 512 KB |
| `example-missing-solution` | no `leap.sno` | `error`; the solution file was not found |
| `example-changed-description` | sets `DESCRIPTION` | `pass`; 9 marked lines and a summary, so the results are matched by position, not by name |

Still to add: a test whose code has `+` continuation lines (no exercise of the track has one yet), and a solution that
prints a line ending in ` ... OK` itself.
