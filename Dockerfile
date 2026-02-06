FROM nginx:latest

RUN apt update && apt install -y awscli

CMD aws s3 cp s3://amzn-buckt-min-2000/index.html /usr/share/nginx/html/index.html \
    && nginx -g 'daemon off;'
