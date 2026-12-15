FROM ubuntu:latest
COPY . /local_build
WORKDIR /local_build
RUN apt update
RUN ./install_deps.sh
RUN apt-get update && apt-get install -y \
    debian-archive-keyring \
    ca-certificates \
    sudo \
    uidmap && \
    rm -rf /var/lib/apt/lists/*
VOLUME /proj_dir
VOLUME /deploy
RUN useradd -m -s /bin/bash builder && \
    echo "builder ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers && \
    usermod --add-subuids 100000-165535 --add-subgids 100000-165535 builder
RUN chown -R builder:builder /local_build
USER builder
ENV USER=builder
ENTRYPOINT /local_build/rpi-image-gen build -S /proj_dir -c /proj_dir/config.yaml -- IGconf_sys_deploydir=/deploy
