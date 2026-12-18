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

`results.json` is indented, one member a line (`JSON_ENCODE` with an indent), so a difference shows the lines that
changed.

After a change that is meant to alter results, run `bin/run-tests.sh`, read the difference, and copy the new
`results.json` over `expected_results.json`. The files are the same on CSNOBOL4 2.3.5+ (the image) and 2.3.3.

The exercises `wordy`, `affine-cipher` and `kindergarten-garden` are copies from the track too. `diamond` is not in the
track: its `test.sno` was generated for this test, because no exercise of the track has `+` continuation lines in a
test. `example-endless-loop` takes 15 seconds.

The names of the leap tests, such as "year divisible by 100 but not by 3", are Exercism's own, from
`problem-specifications`.

| Folder | Solution | Result it should give |
| --- | --- | --- |
| `example-success` | `.meta/example.sno` | `pass`; 9 tests pass |
| `example-partial-fail` | divisible by 4 only | `fail`; the 3 century tests fail |
| `example-all-fail` | `RESULT = 2` | `fail`; all 9 fail |
| `example-empty-file` | an empty file | `fail`; 5 pass (a null `RESULT` equals an expected 0), 4 fail |
| `example-syntax-error` | a missing `)` | `error`; CSNOBOL4's compile message with the line in `leap.sno`, not `test.sno` (the run itself only says Error 24) |
| `example-runtime-error` | calls `REMAINDER`, which does not exist, for century years | `fail`; tests 1 to 4 pass, tests 5 to 9 are each an `error` at `leap.sno:6`, each from a run of its own |
| `example-goto-end` | `:F(END)` for years that 4 does not divide | `fail`; tests 1 and 2 are an `error` (a transfer to `END` ends the test program), tests 3 to 9 run again and pass |
| `example-endless-loop` | a loop | the first test `error` after the time limit (15 s for all runs), the rest not run; this fixture takes the whole 15 s |
| `example-student-output` | prints `Checking <year>` | `pass`; each test's `output` is its own line |
| `example-long-output` | prints 750 characters per test | `pass`; each `output` cut at 500 characters, with the truncation note |
| `example-too-much-output` | prints without end | the first test `error` once the output passes 512 KB |
| `example-missing-solution` | no `leap.sno` | `error`; the solution file was not found |
| `example-changed-description` | sets `DESCRIPTION` | `pass`; 9 marked lines and a summary, so the results are matched by position, not by name |
| `example-error-every-test` | calls an undefined function | `error`; the message of the first test and what it printed |
| `example-misleading-output` | divisible by 4 only, and prints ` ... OK` and summary lines itself | `fail`; those lines are `output`, and the 3 century tests still fail |
| `example-invalid-bytes` | prints UTF-8, a byte that is not UTF-8, a NUL and a control character | `pass`; the byte is U+FFFD, the NUL is dropped |
| `example-wrong-datatype` | `1.0` for years that 400 divides | `fail`; tests 7 and 8 are an `error` that says what `RESULT` must be |
| `example-error-messages` | `wordy` | `pass`; expected values that are error messages |
| `example-nested-inputs` | `affine-cipher` | `pass`; inputs such as `input.key.a` |
| `example-quoted-names` | `kindergarten-garden` | `pass`; test names in double quotes, with a `'` in them |
| `example-long-expected` | `diamond` | `pass`; `test_code` with `+` continuation lines |
