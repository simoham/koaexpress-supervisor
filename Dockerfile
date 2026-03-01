FROM alpine:3.23.3 

WORKDIR /app

RUN apk add nodejs npm supervisor

COPY . . 

RUN cd /app/express-app && npm install
RUN cd /app/koa-app && npm install

expose 3333
expose 3334

CMD ["supervisord"]
