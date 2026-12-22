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

workflow PRELOAD_CONTAINERS {
    ch = channel.value("a")

    COPY_FILE(ch)
    ZIP_OUTPUT(ch)
    CUSTOM_DUMPSOFTWAREVERSIONS(ch)
}