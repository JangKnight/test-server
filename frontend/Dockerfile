FROM node:20-alpine AS builder

WORKDIR /app

# Install dependencies first (cached by Docker unless package.json changes)
COPY package*.json ./
RUN npm ci

# Copy your source code and run the production build (outputs to /app/dist)
COPY . .
RUN npm run build



FROM nginx:alpine

COPY --from=builder /app/dist /usr/share/nginx/html

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 4444

CMD ["nginx", "-g", "daemon off;"]
