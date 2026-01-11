FROM ghcr.io/gleam-lang/gleam:v1.14.0-erlang-alpine

RUN apk add --no-cache build-base

WORKDIR /prebuild

COPY gleam.toml .
RUN gleam deps download && gleam build
