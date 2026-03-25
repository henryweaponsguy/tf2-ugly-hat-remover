FROM debian:latest

RUN apt-get update && apt-get install -y \
    curl \
    python3 \
    python3-pip \
    python3-venv \
    unzip \
    && rm -rf /var/lib/apt/lists/*


WORKDIR /tfmod


COPY build_mod.sh /tfmod/build_mod.sh


CMD ["tail", "-f", "/dev/null"]
