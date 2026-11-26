FROM node:22-alpine3.23

RUN apk add build-base python3

WORKDIR /app
COPY package*.json .
RUN npm ci

COPY . .

CMD ["node", "polaris.js"]