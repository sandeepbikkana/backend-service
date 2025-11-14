# 1. BUILDER STAGE — installs deps, builds admin panel
FROM node:20-alpine AS builder

RUN apk add --no-cache python3 make g++ git

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci

COPY . .

RUN npm run build

RUN npm prune --production
# 2. PRODUCTION STAGE — copies built files, runs as non-root user
FROM node:20-alpine AS runner

WORKDIR /app

RUN addgroup -S strapi && adduser -S -G strapi strapi

COPY --from=builder --chown=strapi:strapi /app ./

ENV NODE_ENV=production
EXPOSE 1337

USER strapi

CMD ["npm", "start"]
