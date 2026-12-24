FROM node:22-alpine
WORKDIR /app
COPY . .
ENV DB_FILE=/data/krikbuzz.db
RUN mkdir /data
EXPOSE 3000
CMD ["node","server.js"]
