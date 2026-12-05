FROM kalilinux/kali-rolling

COPY ./installer.sh /
COPY ./local-packages/libfuse2t64_2.9.9-9+b2_amd64.deb /tmp/

WORKDIR /

# docker build needs buildkit enabled
RUN --mount=type=bind,target=/installer,source=./installer \
    apt-get update && \
    apt-get -y upgrade && \
    apt-get -y install wget kmod procps sudo dialog apt curl git 7zip \
        libppi-perl libperl-critic-perl adduser && \
    apt-get -y install /tmp/libfuse2t64_2.9.9-9+b2_amd64.deb && \
    rm -f /tmp/libfuse2t64_2.9.9-9+b2_amd64.deb && \
    yes | /installer.sh -s -D && \
    ulimit -c 0 && rm -rf /var/lib/apt/lists/*

WORKDIR /emba

# nosemgrep
ENTRYPOINT [ "/bin/bash" ]

