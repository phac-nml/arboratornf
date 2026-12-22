/*
Runs a minimal process for each container used by the pipeline (one per process under modules/)
to force the container images to be downloaded prior to running the full pipeline.

Process names and container definitions mirror those in modules/ so that the same configuration
(e.g., container options) is applied. All processes use the 'process_single' label since they do
no real work. Processes in modules/ that use 'exec:' (BUILD_CONFIG, MAP_TO_TSV, WRITE_METADATA)
do not run in a container and are excluded.
*/

process ARBORATOR {
    label 'process_single'

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
    'https://depot.galaxyproject.org/singularity/arborator%3A1.2.2--pyhdfd78af_0' :
    'biocontainers/arborator:1.2.2--pyhdfd78af_0' }"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

process ARBOR_VIEW {
    label "process_single"

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/python%3A3.12' :
        'biocontainers/python:3.12' }"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

process COPY_FILE {
    label "process_single"

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
    'https://depot.galaxyproject.org/singularity/ubuntu%3A20.04' :
    'nf-core/ubuntu:22.04' }"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

process LOCIDEX_CONCAT {
    label 'process_single'

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/csvtk:0.30.0--h9ee0642_0' :
        'biocontainers/csvtk:0.30.0--h9ee0642_0' }"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

process LOCIDEX_MERGE {
    label 'process_single'

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/locidex%3A0.4.0--pyhdfd78af_0' :
        'biocontainers/locidex:0.4.0--pyhdfd78af_0' }"

    containerOptions "${task.ext.containerOptions ?: ''}"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

process ZIP_OUTPUT {
    label 'process_single'

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/p7zip:16.02' :
        'biocontainers/p7zip:16.02' }"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

process CUSTOM_DUMPSOFTWAREVERSIONS {
    label 'process_single'

    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/multiqc:1.15--pyhdfd78af_0' :
        'biocontainers/multiqc:1.15--pyhdfd78af_0' }"

    input:
    val(in)

    output:
    val(in)

    script:
    """
    echo "Hello World"
    """
}

workflow PRELOAD_CONTAINERS {
    main:
    ch = channel.value("a")

    ARBORATOR(ch)
    ARBOR_VIEW(ch)
    COPY_FILE(ch)
    LOCIDEX_CONCAT(ch)
    LOCIDEX_MERGE(ch)
    ZIP_OUTPUT(ch)
    CUSTOM_DUMPSOFTWAREVERSIONS(ch)

    // Emits a single value once all processes have completed
    done = ARBORATOR.out
        .mix(ARBOR_VIEW.out, COPY_FILE.out, LOCIDEX_CONCAT.out, LOCIDEX_MERGE.out,
            ZIP_OUTPUT.out, CUSTOM_DUMPSOFTWAREVERSIONS.out)
        .collect()
        .map { true }

    emit:
    done
}
