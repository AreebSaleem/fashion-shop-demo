# Build stage
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# Run stage: nginx serves the SPA, json-server provides /api
FROM node:20-alpine
RUN apk add --no-cache nginx
WORKDIR /app
RUN npm install -g json-server@1.0.0-beta.1
COPY --from=build /app/dist ./dist
COPY src/data/db.json ./db.json
COPY nginx.conf /etc/nginx/http.d/default.conf
EXPOSE 80
CMD sh -c "json-server db.json --host 127.0.0.1 --port 3000 & exec nginx -g 'daemon off;'"
