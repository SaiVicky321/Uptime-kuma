FROM node:20-slim AS build
WORKDIR /app
COPY package*.json ./
RUN npm install --include=dev --no-audit --no-fund --legacy-peer-deps
COPY . .
RUN npm run build
RUN npm prune --production

# Stage 2 - Runtime
FROM gcr.io/distroless/nodejs20-debian12
WORKDIR /app

# Copy everything except what we explicitly don't need
COPY --from=build /app ./

# Remove build-time files (optional but saves space)
# RUN statements won't work in distroless, so we handle this in build stage

CMD ["server/server.js"]
