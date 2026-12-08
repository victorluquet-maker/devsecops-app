# ---- Etape 1 : installation des dependances de production ----
FROM node:26-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund

# ---- Etape 2 : image finale minimale ----
FROM node:26-alpine
LABEL org.opencontainers.image.source="https://github.com/victorluquet-maker/devsecops-app"
LABEL org.opencontainers.image.description="Application de demonstration DevSecOps"

# Correctifs de securite Alpine + suppression des outils inutiles a l'execution
RUN apk upgrade --no-cache \
 && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx \
           /opt/yarn* /usr/local/bin/yarn /usr/local/bin/yarnpkg

WORKDIR /app
ENV NODE_ENV=production
COPY --from=deps /app/node_modules ./node_modules
COPY app.js ./

# Ne jamais executer l'application en root
USER node
EXPOSE 3000
CMD ["node", "app.js"]
