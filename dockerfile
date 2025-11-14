FROM node:20

WORKDIR /app

COPY package.json package-lock.json ./


RUN npm install


COPY . .


EXPOSE 1337


ENV NODE_ENV=production

RUN npm run build

CMD ["npm", "start"]