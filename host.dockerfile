FROM ubuntu:22.04

RUN apt update && \
    apt install -y iptables ncat iproute2 vim

CMD ["/bin/bash"]
