# phac-nml/arboratornf: Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## In progress

## Added

- Added `--preload_containers` parameter to pull all pipeline containers up-front before running the main pipeline.

## Changed

- Samplesheet metadata values now support special characters ( `""`, `\t`, `\n`, and `\`). [PR 90](https://github.com/phac-nml/arboratornf/pull/90)
- Adjusted regexes/validation to allow for empty strings to be passed selected parameters: `--ar_config ""` and `--output_prefix ""`. [PR 91](https://github.com/phac-nml/arboratornf/pull/91)
- Updated GitHub actions and workflows based on those from the `nf-core` pipeline template version `4.2.2`. Fixed a few `nf-core` linting errors. [PR 91](https://github.com/phac-nml/arboratornf/pull/91)

## [0.10.0] - 2026-10-04

### Added

- A ArboratorNF-specific JSON output schema that the nf-iridanext plugin will automatically validate its output against. Currently, this schema enforcement is only enabled during testing. [PR 88](https://github.com/phac-nml/arboratornf/pull/88)
- Added JSON samplesheet support. [PR 89](https://github.com/phac-nml/arboratornf/pull/89)

### Changed

- Migrated nf-validation to nf-schema for samplesheet validation. [PR 89](https://github.com/phac-nml/arboratornf/pull/89)
- Dropped back support to all Nextflow versions below 25.10.0, required by nf-schema. [PR 89](https://github.com/phac-nml/arboratornf/pull/89)

## [0.9.2] - 2026-04-09

### Fixed

- Corrected some parameter names in the automatic config generation process. [PR 84](https://github.com/phac-nml/arboratornf/pull/84)

### Updated

- Set nextflow version 25.10.4 to replace 'latest-everything' to confirm compatibility with next IRIDA-Next nextflow version in `.github/workflows` for nf-test. [PR 85](https://github.com/phac-nml/arboratornf/pull/85)
- Updated resource labels for `ARBOR_VIEW` and `LOCIDEX_MERGE` to be `process_single` so that the pipeline runs more efficiently. [PR 86](https://github.com/phac-nml/arboratornf/pull/86).

## [0.9.1] - 2026-02-10

### Updated

- `arborator` version used in `ARBORATOR` module updated from `1.2.1` to `1.2.2`. [PR 78](https://github.com/phac-nml/arboratornf/pull/78)
- `ArborView` version to [v.0.1.3](https://github.com/phac-nml/ArborView/releases/tag/v0.1.3). Update `assets/AborView.html` in pipeline with [html/table.html](https://github.com/phac-nml/ArborView/blob/1b1d2ed4cc49947f15f77e53441a6382c0fa63c9/html/table.html). [PR #81](https://github.com/phac-nml/arboratornf/pull/81)

### Added

- Added the parameter `--ar_max_cpus` which passes an integer to the option `--n_threads` in `arborator` of the `ARBORATOR` process. The default is set to 4-cpus, and if `task.cpus` is less than `--ar_max_cpus` that value is passed to `arborator` instead.[PR 77](https://github.com/phac-nml/arboratornf/pull/77)
- Added the parameter `--ignore_empty_metadata_partition`to exclude samples with no `metadata_partition` in the samplesheet. [PR 79](https://github.com/phac-nml/arboratornf/pull/79)

### Modified

- Rename the `tree_distances` and `sort_matrix` parameters to follow naming convention: adding `ar_` prefix for `arborator` parameters. [PR 80](https://github.com/phac-nml/arboratornf/pull/80)

## [0.9.0] - 2026-01-19

### Added

- `--sort_matrix`: An option to sort input samples alphabetically before processing them. The order of samples has an effect on the assigned cluster labels and rarely the clustering itself. In particular, the arbitrary label assigned to each cluster is determined by the order of the samples. However, tie-breaking in the hierarchical clustering procedure is resolved by sample order, and this can create differences in the actual cluster and not just the labels assigned to those clusters. Sorting samples ensures that the same inputs always generate the same outputs, even when they're re-arranged. [PR 72](https://github.com/phac-nml/arboratornf/pull/72)

### Changed

- Modified `MAP_TO_TSV` to keep columns when custom metadata headers are provided. [PR 71](https://github.com/phac-nml/arboratornf/pull/71)

### Fixed

- A bug where the first sample in the sample sheet would never be considered as an outlier, even if it had a distance to all samples in the cluster that was beyond the threshold. [PR 72](https://github.com/phac-nml/arboratornf/pull/72)

## [0.8.1] - 2025-12-04

### Changed

- Changed restrictions on input metadata so only `\n`, `\t`, `"`, and `\` are disallowed and added test cases for special characters. [PR 65](https://github.com/phac-nml/arboratornf/pull/65)

### Added

- Numerous PNC-specific configured tests. [PR 67](https://github.com/phac-nml/arboratornf/pull/67) [PR 69](https://github.com/phac-nml/arboratornf/pull/69)

## [0.8.0] - 2025-11-25

### Changed

- The number of metadata columns in the sample sheet has been increased from 16 to 50. [PR 59](https://github.com/phac-nml/arboratornf/pull/59)

### Added

- A module for zipping files from `aborview`,`arborator` and `software_versions.yml` when a new parameter `zip_cluster_results` is true. [PR #58](https://github.com/phac-nml/arboratornf/pull/58)
- A parameter `--output_prefix` for renaming files with a prefix `"${output_prefix}_"` (Default: null). [PR #60](https://github.com/phac-nml/arboratornf/pull/60)
- A parameter `--prefix_include_date` for renaming files with a prefix date `"{YYYY-MM-DD}_"`. [PR #60](https://github.com/phac-nml/arboratornf/pull/60)

### Modified

- Arborator `1.2.0` output excel file `metadata.included.xlsx` is renamed to `metadata.linelist.xlsx`. [PR #61](https://github.com/phac-nml/arboratornf/pull/61)

### Updated

- Arborator version to [1.2.0](https://github.com/phac-nml/arborator/releases/tag/1.2.0). [PR #62](https://github.com/phac-nml/arboratornf/pull/62)
  - Includes an additional XLSX-formatted output files for the `cluster_summary.tsv` and `metadata.included.tsv` files.
  - Includes a parameter `tree_distances` which instructs GAS to interpret distance matrices distances as either `cophenetic` (the distance at which two clusters or leaves cluster together) or `patristic` (the sum of branch lengths between clusters or leaves).

## [0.7.0] - 2025-10-01

### Changed

- The number of metadata columns in the sample sheet has been increased from 8 to 16. [PR 56](https://github.com/phac-nml/arboratornf/pull/56)

## [0.6.0] - 2025-09-09

### Updated

- arborator to version [1.1.0](https://github.com/phac-nml/arborator/releases/tag/1.1.0). [PR #53](https://github.com/phac-nml/arboratornf/pull/53)
- Workflow tests to pass after minor arborator changes. [PR #53](https://github.com/phac-nml/arboratornf/pull/53)

## [0.5.4] - 2025-09-05

### `Updated`

- Upgraded `locidex` to [v.0.4.0](https://github.com/phac-nml/locidex/releases/tag/v0.4.0). [PR #52](https://github.com/phac-nml/arboratornf/pull/52)

### `Added`

- Added a process level `nf-test` for `LOCIDEX_MERGE` to confirm backward compatibility between MLST JSON files with and without a `"manfiest"` key. [PR 33](https://github.com/phac-nml/fastmatchirida/pull/33)

## [0.5.3] - 2025-08-08

### `Updated`

- Upgraded ArborView to [v.0.1.2](https://github.com/phac-nml/ArborView/releases/tag/v0.1.2). Update `assets/AborView.html` in pipeline with [html/table.html](https://github.com/phac-nml/ArborView/blob/v0.1.2/html/table.html). [PR #50](https://github.com/phac-nml/arboratornf/pull/50)

## [0.5.2] - 2025-07-07

### `Updated`

- Updated the template ArborView html file `assets/ArborView.html` based on the the commit [a826e1f](https://github.com/phac-nml/ArborView/commit/a826e1f142eec2a6d599a10874f74318530546a2) of the `html/table.html` file in ArborView `v.0.1.1` [release](https://github.com/phac-nml/ArborView/releases/tag/v0.1.1). [PR #48](https://github.com/phac-nml/arboratornf/pull/48)

- Updated the arborator container (build 0 -> 1) which includes an update to the dependency of `profile_dists`. [PR #48](https://github.com/phac-nml/arboratornf/pull/48)

## [0.5.1] - 2025-06-04

### `Fix`

- Updated the template ArborView html file `assets/ArborView.html` based on the the commit [046ed92](https://github.com/phac-nml/ArborView/commit/046ed92021fe37016d771c6dc69fdbe8e204a70f) to the `html/table.html` file in ArborView `v.0.1.0` that fixes rendering of plots. [PR #45](https://github.com/phac-nml/arboratornf/pull/45)

## [0.5.0] - 2025-06-03

### `Updated`

- Updated `ArborView` to version [0.1.0](https://github.com/phac-nml/ArborView/releases/tag/v0.1.0). [PR #43](https://github.com/phac-nml/arboratornf/pull/43)
  - `assets/ArborView.html` replaced with [table.html](https://github.com/phac-nml/ArborView/blob/v0.1.0/html/table.html)
  - `bin/inline_arborview.py` replaced with [fillin_data.py](https://github.com/phac-nml/ArborView/blob/v0.1.0/scripts/fillin_data.py)
  - line 32 of `ARBOR_VIEW` process outputs `0.1.0` now to `software_versions.yml`

### `Enhancement`

- `locidex merge` in `0.3.0` now performs the functionality of `input_assure` (checking sample name against MLST profiles). This allows `arboratornf` to remove `input_assure` so that the MLST JSON file is read only once, and no longer needs to re-write with correction. [PR #44](https://github.com/phac-nml/arboratornf/pull/44)
- Added a pre-processing step to the input of `LOCIDEX_MERGE` that splits-up samples, into batches (default batch size: `100`), to allow for `LOCIDEX_MERGE` to be run in parallel. To modify the size of batches use the parameter `--batch_size n`. [PR #44](https://github.com/phac-nml/arboratornf/pull/44)

## [0.4.0] - 2025-05-26

### `Updated`

- Update the `arborator` software to version [1.0.6](https://github.com/phac-nml/arborator/releases/tag/1.0.6). [PR #41](https://github.com/phac-nml/arboratornf/pull/41)
- Updated `nf-iridanext` plugin to version [0.3.0](https://github.com/phac-nml/nf-iridanext/releases/tag/0.3.0). [PR #41](https://github.com/phac-nml/arboratornf/pull/41)
- Updated `ArborView` to version [0.0.9](https://github.com/phac-nml/ArborView/releases/tag/v0.0.9). [PR #41](https://github.com/phac-nml/arboratornf/pull/41)
- Updated `locidex` to version [0.3.0](https://github.com/phac-nml/locidex/releases/tag/v0.3.0). [PR #41](https://github.com/phac-nml/arboratornf/pull/41)

### `Changed`

- Changed the arborator Nextflow module to print the versions of `gas` and `profile_dists` to make it easier to verify which versions of those software were used. [PR #41](https://github.com/phac-nml/arboratornf/pull/41)

### `Removed`

- Removed `matrix.pq` (parquet) file in IRIDA Next JSON. [PR #41](https://github.com/phac-nml/arboratornf/pull/41)

## [0.3.6] - 2025-05-05

### `Fix`

- Fixes the issue [#38](https://github.com/phac-nml/arboratornf/issues/38) `metadata_partition` containing a "." were leading to misnamed Arborview output files. [PR #38](https://github.com/phac-nml/arboratornf/pull/38)

### `Added`

- `/pipeline_info/software_versions.yml` now added to the global files in the `iridanext.output.json.gz` to allow IRIDA-Next users access to software versions. [PR #38](https://github.com/phac-nml/arboratornf/pull/38)

## [0.3.5] - 2025-04-16

### `Updated`

- Update the `ArborView` version to [0.0.8](https://github.com/phac-nml/ArborView/releases/tag/v0.0.8) (i.e. replace `bin/inline_arborview.py` with `scripts/fillin_data.py` and `assets/ArborView.html` with `html/table.html`) [PR #33](https://github.com/phac-nml/arboratornf/pull/33)
- Update the `aborator` container [build](https://github.com/bioconda/bioconda-recipes/pull/55278) which in turn updates the dependency, `profile_dists`, to version 1.0.4 [PR #36](https://github.com/phac-nml/arboratornf/pull/36)

### `Changed`

- Changed the defaults for the `arborator` parameter `--ar_thresholds` from "10,9,8,7,6,5,4,3,2,1" to "100,50,25,20,15,10,5,0" [PR #35](https://github.com/phac-nml/arboratornf/pull/35)

## [0.3.4] - 2025-03-20

### `Changed`

- Updated the build of the arborator container in order to update the `genomic_address_service` dependency to [version 0.1.5](https://github.com/phac-nml/genomic_address_service/releases/tag/0.1.5). See [PR #31](https://github.com/phac-nml/arboratornf/pull/31).
- Fixed some nf-core linting warnings and moved arborview.nf and map_to_tsv.nf modules to subfolders. See [PR #31](https://github.com/phac-nml/arboratornf/pull/31).
- Removed unneeded input_check.nf. See [PR #31](https://github.com/phac-nml/arboratornf/pull/31).

## [0.3.3] - 2025-02-11

- Updated the build of the arborator container in order to update the `genomic_address_service` dependency to [version 0.1.4](https://github.com/phac-nml/genomic_address_service/releases/tag/0.1.4).

## [0.3.2] - 2025-01-15

- Updated the build of the arborator container in order to update the `genomic_address_service` dependency to [version 0.1.3](https://github.com/phac-nml/genomic_address_service/releases/tag/0.1.3), which fixes an issue with branch lengths in Newick files [PR 27](https://github.com/phac-nml/arboratornf/pull/27).

## [0.3.1] - 2024-11-05

- Fixed the replacement of `docker.userEmulation` with `docker.runOptions      = '-u $(id -u):$(id -g)'` that was causing a bug in Azure

## [0.3.0] - 2024-10-21

- Added the ability to include a `sample_name` column in the input samplesheet.csv. Allows for compatibility with IRIDA-Next input configuration.

  - `sample_name` special characters will be replaced with `"_"`
  - If no `sample_name` is supplied in the column `sample` will be used
  - To avoid repeat values for `sample_name` all `sample_name` values will be suffixed with the unique `sample` value from the input file

  - Fixed linting issues in CI caused by nf-core 3.0.1

## [0.2.0] - 2024-09-05

### `Changed`

- Upgraded `locidex/merge` to version `0.2.3` and updated `input_assure.py` and test data for compatibility with the new `mlst.json` allele file format.
  - [PR19](https://github.com/phac-nml/arboratornf/pull/19)

This pipeline is now compatible only with output generated by [Locidex v0.2.3+](https://github.com/phac-nml/locidex) and [Mikrokondo v0.4.0+](https://github.com/phac-nml/mikrokondo/releases/tag/v0.4.0).

## [0.1.0] - 2024-08-20

Initial release of the arboratornf pipeline to be used for running [Arborator](https://github.com/phac-nml/arborator) under Nextflow.

### `Added`

- Basic functionality of Arborator.
- Added support for metadata.
- Automatically generate Arborator config files.
- ArborView integration.

[0.1.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.1.0
[0.2.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.2.0
[0.3.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.0
[0.3.1]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.1
[0.3.2]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.2
[0.3.3]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.3
[0.3.4]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.4
[0.3.5]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.5
[0.3.6]: https://github.com/phac-nml/arboratornf/releases/tag/0.3.6
[0.4.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.4.0
[0.5.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.5.0
[0.5.1]: https://github.com/phac-nml/arboratornf/releases/tag/0.5.1
[0.5.2]: https://github.com/phac-nml/arboratornf/releases/tag/0.5.2
[0.5.3]: https://github.com/phac-nml/arboratornf/releases/tag/0.5.3
[0.5.4]: https://github.com/phac-nml/arboratornf/releases/tag/0.5.4
[0.6.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.6.0
[0.7.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.7.0
[0.8.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.8.0
[0.8.1]: https://github.com/phac-nml/arboratornf/releases/tag/0.8.1
[0.9.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.9.0
[0.9.1]: https://github.com/phac-nml/arboratornf/releases/tag/0.9.1
[0.9.2]: https://github.com/phac-nml/arboratornf/releases/tag/0.9.2
[0.10.0]: https://github.com/phac-nml/arboratornf/releases/tag/0.10.0
