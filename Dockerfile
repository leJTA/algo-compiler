# BUILD
FROM debian:trixie-slim AS builder

# install dependencies
RUN apt update
RUN apt upgrade -y
RUN apt install -y gcc build-essential cmake libboost-system-dev

# copy source
RUN mkdir -p /usr/src/algo-compiler /data
COPY src /usr/src/algo-compiler/src
COPY CMakeLists.txt /usr/src/algo-compiler/.

# build source
WORKDIR /usr/src/algo-compiler
RUN cmake -S . -B build/release -DCMAKE_BUILD_TYPE=Release
RUN cmake --build build/release -j

# PRODUCTION
FROM debian:trixie-slim

ARG UID=10000
ARG GID=10001

RUN groupadd -g ${GID} appuser && \
    useradd -m -r -u ${UID} -g ${GID} appuser

RUN mkdir -p /data && chown appuser:appuser -R /data

# copy executable
COPY --from=builder /usr/src/algo-compiler/build/release/bin/compiler /usr/local/bin/compiler

# switch to non root user
USER appuser

# startup command
ENTRYPOINT ["compiler"]
# example : docker run -it --rm -v $(pwd)/examples:/data -w /data registry.gitlab.com/le_jta/algo-compiler:latest gcd.txt