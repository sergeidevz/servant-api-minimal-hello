FROM haskell:9.6.7 AS build

WORKDIR /app

COPY . .

RUN stack build --copy-bins --local-bin-path /app/.stack-bin


FROM debian:bookworm-slim

WORKDIR /app

COPY --from=build /app/.stack-bin/hello-api-exe /usr/local/bin

EXPOSE 9000

CMD ["hello-api-exe"]
