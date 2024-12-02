# syntax=docker/dockerfile:1

FROM node:lts-alpine
WORKDIR /app
COPY . .
COPY node_modules ./node_modules
RUN yarn install --production
RUN yarn config set registry https://registry.npmjs.org/ \
    && for i in {1..5}; do yarn install --production && break || sleep 5; done
CMD ["node", "src/index.js"]
EXPOSE 3000