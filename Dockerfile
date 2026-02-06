FROM nginx:latest

RUN apt update && apt install -y awscli

CMD aws s3 cp s3://my-static-site-bucket-292000/ /usr/share/nginx/html/ --recursive \
    && nginx -g 'daemon off;'
