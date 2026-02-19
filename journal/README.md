# Tests

These are the additonal tests for Spectre versions different from V1.
The V1 test cases can be found the sources folder.

There are sub-folders v4_tests, v5_tests, v2_tests, sls_tests and combinations_tests containing examples. Each sub-folder provides its own script to execute all the tests inside it. They are also a pointer on how to use the tool. Some sub-folders have additional README files with more information.


The different versions can be selected using the --version flag. The different versions are:

- 1 : V1 (original implementation of Spectector)
- 2 : Spectre V2
- 4 : Spectre V4
- 5 : Spectre V5
- 6 : Spectre SLS

and any combination of those versions that are allowed. Versions that are not allowed are combinations of 5 and 6, because they speculate on the same instructions. More details in the paper. For example:

- 14 : Spectre V1 + Spectre V4
- 45 : V4 + V5
- 15 : V1 + V5
- 145: V1 + V4 + V5
- 1245 : V1 + V2 + V4 + V5

See the provided scripts to see examples for the usage.