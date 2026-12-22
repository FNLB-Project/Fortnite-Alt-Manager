# Builder
FROM docker.io/oven/bun:alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645 AS builder
WORKDIR /bot/

ENV NODE_ENV=production

COPY . ./

RUN bun install --production --frozen-lockfile --ignore-scripts

# Runner
FROM docker.io/oven/bun:distroless@sha256:68cb4fac8a13b70a8f4921ef471fef7978959debf5b7381210665a873b354df2 AS runner
WORKDIR /bot/

ENV NODE_ENV=production

COPY --from=builder --chown=65532:65532 /bot /bot

USER 65532:65532

CMD ["src/index.ts"]
