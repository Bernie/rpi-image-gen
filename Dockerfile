FROM ubuntu:latest
COPY . /local_build
WORKDIR /local_build
RUN apt update
RUN ./install_deps.sh
VOLUME /proj_dir
VOLUME /work_dir
ENTRYPOINT /local_build/rpi-image-gen build -S /proj_dir -c /proj_dir/config.yaml -B /work_dir
