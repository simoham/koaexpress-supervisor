FROM alpine:3.23.3 

WORKDIR /app

RUN apk add nodejs npm supervisor && mkdir -p /var/log/supervisor

COPY . . 

RUN cd /app/express-app && npm install
RUN cd /app/koa-app && npm install


RUN cd supervisord && cp supervisord.conf /etc
RUN cd supervisord && cp -r supervisor.d /etc

EXPOSE 3333
EXPOSE 3334

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]
