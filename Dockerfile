FROM node:lts-alpine AS node-app

WORKDIR /app

COPY package.json .

RUN npm install

COPY . .
RUN npm run build 

FROM nginx:1.31.11

COPY --from=node-app /app/build /usr/share/nginx/html

EXPOSE 80
