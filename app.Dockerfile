# The L4 fixture's second application (spec §13.4, L4-BI): built on the python-django preset's base image, which CI
# names in BASE from delivery/base-images.yaml, so its build passes only once the base image is built, signed and
# recorded. It copies its Procfile alone, so a build takes seconds; L4 never runs it.
ARG BASE
FROM ${BASE}
COPY Procfile /app/Procfile
