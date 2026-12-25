FROM archlinux:latest
# non-root user with passwordless sudo, plus what install.sh and verify.sh need
RUN pacman -Syu --noconfirm --needed git curl sudo openssh \
 && pacman -Scc --noconfirm \
 && useradd -m -s /bin/bash tester \
 && echo 'tester ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/tester && chmod 440 /etc/sudoers.d/tester
USER tester
WORKDIR /home/tester
