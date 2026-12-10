FROM debian:latest AS build

RUN apt update
RUN apt upgrade -y

# Install build dependencies as per https://codeberg.org/grunfink/snac2
RUN apt install gcc make -y
RUN apt install libssl-dev libcurl4-openssl-dev -y

# Clone the source code
ADD https://codeberg.org/grunfink/snac2.git /src
WORKDIR /src

# Build
RUN make

# Prepare base image
FROM debian:latest AS base
COPY --from=build /src/snac /bin/snac

# libcurl is needed (load-time or dynamic linking)
#
# This package brings in the needed object files
RUN apt update
RUN apt install libcurl4 -y

# Copy over the run script
COPY run.sh /run.sh
RUN chmod +x /run.sh

# Run the run script
ENV SNAC_BASEDIR=/data
CMD /run.sh
