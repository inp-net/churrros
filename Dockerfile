FROM node:24-slim AS base
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
RUN corepack enable
COPY pnpm-lock.yaml /app/pnpm-lock.yaml
COPY package.json /app/package.json
WORKDIR /app

FROM base AS prod-deps
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --prod --frozen-lockfile

FROM base AS build
COPY . /app
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --frozen-lockfile

ARG PUBLIC_API_URL="http://localhost:4000/graphql"
ARG PUBLIC_API_AUTH_URL="http://localhost:4000/auth"
ARG PUBLIC_APP_ID="app.churros"
ARG PUBLIC_ANDROID_SHA256_CERTIFICATE=""
ARG PUBLIC_APPLE_TEAM_ID=""
ENV PUBLIC_API_URL=$PUBLIC_API_URL \
    PUBLIC_API_AUTH_URL=$PUBLIC_API_AUTH_URL \
    PUBLIC_APP_ID=$PUBLIC_APP_ID \
    PUBLIC_ANDROID_SHA256_CERTIFICATE=$PUBLIC_ANDROID_SHA256_CERTIFICATE \
    PUBLIC_APPLE_TEAM_ID=$PUBLIC_APPLE_TEAM_ID

RUN pnpm paraglide:compile && pnpm run build
FROM base

ARG VERSION=dev
ENV VERSION=$VERSION
ARG COMMIT=none
ENV BUILD_COMMIT=$COMMIT

COPY --from=prod-deps /app/node_modules /app/node_modules
COPY --from=build /app/build /app/build
EXPOSE 3000
CMD [ "node", "build/index.js" ]
