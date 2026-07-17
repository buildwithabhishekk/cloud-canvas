### Notes

---
Frontend -> **npm run build** -> create the dist folder [html, css, js files] -> copy content of dist folder in public folder of backend -> add app.use(express.static("public")) in server.js.

---

FROM node:20-alpine -> nodejs (*version 20*) + linux

COPY ./Backend . -> Code (. : all code within backend folder)

RUN npm install -> runs & installs node modules using package.json

CMD ["node", "server.js"] -> cmd to start server 

---

docker build . -t backend-> builds the docker image based on dockerfile config (executes it top to bottom) & **-t backend** to name image to *backend*

---

docker run backend -> runs the server (on top of docker) - not available on localhost

docker run -p 4000:3000 backend -> server is accessible on port 4000 using localhost, though it runs on 3000 in docker environment. It diverts the traffic to 4000.

---