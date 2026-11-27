FROM registry.access.redhat.com/ubi10/go-toolset:latest as builder

WORKDIR /opt/app-root/src

ENV CGO_ENABLED=0
COPY --chown=1001:0 . .
RUN make build

FROM gcr.io/distroless/base-debian13 as app
LABEL service="alertmanager-webhook"
COPY --from=builder /opt/app-root/src/webhook /

ENTRYPOINT ["/webhook"]