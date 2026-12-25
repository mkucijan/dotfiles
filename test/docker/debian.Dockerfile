FROM debian:trixie
# non-root user with passwordless sudo, plus what install.sh and verify.sh need
RUN apt-get update -qq \
 && DEBIAN_FRONTEND=noninteractive apt-get install -yqq --no-install-recommends git curl ca-certificates sudo openssh-client \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -s /bin/bash tester \
 && echo 'tester ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/tester && chmod 440 /etc/sudoers.d/tester
USER tester
WORKDIR /home/tester
