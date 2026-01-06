# [cite_start]Use the official base image [cite: 1]
FROM airbyte/source-declarative-manifest:7.0.4

WORKDIR /airbyte/integration_code

# Create the package directory required by your manifest references
RUN mkdir -p source_declarative_manifest

# Copy files into the package directory
COPY manifest.yaml components.py __init__.py ./source_declarative_manifest/
COPY main.py readme.md ./

# Environment variables for Airbyte to locate your manifest and entrypoint
ENV AIRBYTE_ENTRYPOINT "python /airbyte/integration_code/main.py"
ENV SPEC_FILE "source_declarative_manifest/manifest.yaml"

# [cite_start]Ensure the integration_code directory is in the Python path [cite: 2]
ENV PYTHONPATH=$PYTHONPATH:/airbyte/integration_code