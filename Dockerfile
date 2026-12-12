# Prefer a pinned hash that matches what is used in other test runners.
#
# alpine:3.24.2@sha256:294b683cb724975bec92580e1e685676bd4b50bda910ddb8c51d4cabeaec77e6

# Build CSNOBOL4 from Phil Budne's source release, the version the track's CI uses.
FROM alpine:3.24.2@sha256:294b683cb724975bec92580e1e685676bd4b50bda910ddb8c51d4cabeaec77e6 AS build

ARG CSNOBOL4_VERSION=2.3.3
ARG CSNOBOL4_SHA256=bfd53071d69283776f5b2764f7865d354b89d372569854a18878e59f57388ed2

RUN apk add --no-cache build-base m4 curl

WORKDIR /build
RUN curl -sSfL -o snobol4.tar.gz "https://ftp.regressive.org/snobol4/snobol4-${CSNOBOL4_VERSION}.tar.gz" && \
    echo "${CSNOBOL4_SHA256}  snobol4.tar.gz" | sha256sum -c - && \
    tar xzf snobol4.tar.gz && \
    cd "snobol4-${CSNOBOL4_VERSION}" && \
    ./configure --prefix=/usr/local && \
    make && \
    make install

# Only the interpreter and its library (bq.sno, which every test.sno includes) go into the final image.
FROM alpine:3.24.2@sha256:294b683cb724975bec92580e1e685676bd4b50bda910ddb8c51d4cabeaec77e6

COPY --from=build /usr/local/bin/snobol4 /usr/local/bin/snobol4
COPY --from=build /usr/local/lib/snobol4 /usr/local/lib/snobol4

WORKDIR /opt/test-runner
COPY bin/run.sh bin/run.sno bin/json.sno bin/
ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
