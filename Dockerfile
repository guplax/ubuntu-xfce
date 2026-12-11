FROM docker.io/library/ubuntu:resolute

LABEL org.opencontainers.image.version="26.04"
LABEL org.opencontainers.image.title="ubuntu"

ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Jakarta
ENV TERM=xterm-256color

RUN apt update && \
    apt install -y \
    # xfce4
    xfce4 xfce4-goodies xfce4-pulseaudio-plugin xfce4-battery-plugin xfce4-docklike-plugin xfce4-cpugraph-plugin \
    # used by the sudoers file created below
    sudo-rs \
    # VNC and GPU Acceleration
    tigervnc-standalone-server mesa-utils \
    # others
    apt-utils whiptail tzdata nano && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

RUN usermod --append --groups sudo ubuntu
RUN echo 'ubuntu:ubuntu' | chpasswd

#RUN <<EOF
#useradd -s /bin/bash -m runner
#usermod --append --groups sudo runner
#echo 'runner:runner' | chpasswd
#EOF

COPY --chown=root:root --chmod=440 <<EOF /etc/sudoers.d/prevnpw
#ubuntu	ALL = (ALL:ALL) NOPASSWD: ALL
#runner	ALL = (ALL:ALL) NOPASSWD: ALL

%sudo	ALL = (ALL:ALL) NOPASSWD: ALL
EOF

CMD ["/bin/bash"]
