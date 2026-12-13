ARG GO_VERSION=1.27.5
ARG ALPINE_VERSION=3.25

FROM golang:${GO_VERSION}-alpine${ALPINE_VERSION}

# Install packages
RUN apk add -q --update --progress --no-cache \
    git \
    make \ 
    openssh-client \
    sudo