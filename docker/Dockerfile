FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    coreutils \
    gawk \
    sed \
    grep \
    unzip \
    zip \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /workspace
COPY ./ /workspace
RUN chmod +x /workspace/task/bin/log-analyze.sh /workspace/task/tests/run_tests.sh
CMD ["/bin/bash", "-lc", "/workspace/task/tests/run_tests.sh"]

