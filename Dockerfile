FROM registry.suse.com/bci/bci-base:15.7

WORKDIR /backup

RUN zypper in -y openssh unzip
RUN curl -O https://releases.hashicorp.com/vault/1.21.1/vault_1.21.1_linux_amd64.zip
RUN unzip vault_1.21.1_linux_amd64.zip
RUN rm vault_1.21.1_linux_amd64.zip
RUN mv vault /usr/local/bin

COPY backup.sh .

RUN chmod +x backup.sh

