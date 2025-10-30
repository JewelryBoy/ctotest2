# Multi-stage Dockerfile for Node.js Backend

FROM node:18-alpine AS base

WORKDIR /app

RUN apk add --no-cache libc6-compat

COPY package*.json ./

FROM base AS development

RUN npm ci

COPY . .

EXPOSE 3000

CMD ["npm", "run", "dev"]

FROM base AS builder

RUN npm ci

COPY . .

RUN npm run build || echo "Build script not yet configured"

FROM base AS production

ENV NODE_ENV=production

RUN npm ci --only=production && npm cache clean --force

COPY --from=builder /app/dist ./dist
COPY --from=builder /app/package*.json ./

RUN addgroup -g 1001 -S nodejs
RUN adduser -S nodejs -u 1001

USER nodejs

EXPOSE 3000

CMD ["node", "dist/index.js"]
