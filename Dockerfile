FROM node:24

WORKDIR /usr/src/app

COPY ./package*.json ./

RUN npm install
RUN truffle unbox bnb-chain/BSC-Truffle-Starter-Box

COPY . .

CMD ["node", "--use-system-ca", "app.js"]