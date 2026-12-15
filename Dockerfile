FROM node:24-slim AS base
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
RUN corepack enable
WORKDIR /app
COPY pnpm-lock.yaml package.json pnpm-workspace.yaml ./

FROM base AS build
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --frozen-lockfile
COPY . .

# Fallback values for build arguments, overridden by GitLab CI/CD variables in .gitlab-ci.yml
ARG PUBLIC_API_URL="http://localhost:4000/graphql"
ARG PUBLIC_API_AUTH_URL="http://localhost:4000/auth"
ARG PUBLIC_APP_ID="app.churros"
ARG PUBLIC_ANDROID_SHA256_CERTIFICATE=""
ARG PUBLIC_APPLE_TEAM_ID=""
ARG VERSION=dev
ARG COMMIT=none
ENV PUBLIC_API_URL=$PUBLIC_API_URL \
    PUBLIC_API_AUTH_URL=$PUBLIC_API_AUTH_URL \
    PUBLIC_APP_ID=$PUBLIC_APP_ID \
    PUBLIC_ANDROID_SHA256_CERTIFICATE=$PUBLIC_ANDROID_SHA256_CERTIFICATE \
    PUBLIC_APPLE_TEAM_ID=$PUBLIC_APPLE_TEAM_ID \
    VERSION=$VERSION \
    BUILD_COMMIT=$COMMIT

RUN pnpm paraglide:compile && pnpm run build

FROM joseluisq/static-web-server:2-debian
ENV SERVER_ROOT=/public \
    SERVER_PORT=8080 \
    SERVER_FALLBACK_PAGE=/public/index.html \
    SERVER_HEALTH=false \
    SERVER_IGNORE_HIDDEN_FILES=false
COPY sws.toml ./sws.toml
COPY --from=build /app/build /public
EXPOSE 8080