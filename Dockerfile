FROM alpine:3.23.3 

WORKDIR /app

RUN apk add nodejs npm supervisor

COPY . . 

RUN cd /app/express-app && npm install
RUN cd /app/koa-app && npm install

RUN cp /app//app/express-app/supervisor-express.ini /etc/supervisor/conf.d/

expose 3333
expose 3334

CMD ["supervisord"]
