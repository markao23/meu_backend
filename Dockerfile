FROM elixir:1.15-alpine as builder
ENV MIX_ENV=prod
RUN apk add --no-cache build-base git nodejs npm
WORKDIR /app
COPY mix.exs mix.lock
COPY config config/
RUN mix do deps.get, deps.compile
COPY . .
RUN mix assets.deploy && \
    mix release \

FROM alpine:3.18 as runner
RUN apk add --no-cache libstdc++ openssl ncurses-libs
WORKDIR /app
COPY --from=builder /app/_build/prod/rel/meu_backend .
EXPOSE 4000
CMD ["bin/meu_backend", "eval", "MeuBackend.Release.migrate && bin/meu_backend start"]