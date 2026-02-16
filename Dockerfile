FROM node:20-alpine AS build

WORKDIR /app

COPY package*.json ./

RUN npm install

#  2nd stage

FROM node:20-alpine

WORKDIR /app
 
COPY --from=build /app/node_modules ./node_modules

COPY --from=build /app/package*.json ./

COPY . .

EXPOSE 5173

CMD ["npm", "run" , "dev" , "--","--host"]
