## 1. Running the Backend Server
# FROM node:20-alpine
# COPY ./Backend .
# RUN npm install
# CMD ["node", "server.js"]


## 2. Multi-stage Build

# Build the Frontend [dist folder]
# Copy the dist folder content in Backend / public folder

FROM node:20-alpine as frontend-builder

COPY ./Frontend /app

# all commands will be executed in /app folder
WORKDIR /app

RUN npm install

RUN npm run build

# Build the Backend
FROM node:20-alpine

COPY ./Backend /app

WORKDIR /app

RUN npm install

# Copy the dist folder content in Backend / public folder
COPY --from=frontend-builder /app/dist /app/public

CMD ["node", "server.js"]