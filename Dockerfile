FROM debian:trixie-slim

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
RUN mv build/release/bin/compiler /usr/local/bin/compiler

# cleanup
WORKDIR /
RUN rm -rf /usr/src/algo-compiler
RUN apt autoremove --purge -y gcc build-essential cmake libboost-system-dev

# startup command
ENTRYPOINT ["/usr/local/bin/compiler"]
# example : docker run --rm -v $(pwd):/data -w /data lejta/algo-compiler:latest examples/gcd.txt