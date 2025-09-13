FROM python:3.14.0rc2-alpine3.22

COPY . /project
WORKDIR /project

RUN apk add gcc libc-dev linux-headers
RUN pip install --root-user-action ignore -r requirements.txt

EXPOSE 80
ENTRYPOINT uwsgi --http 0.0.0.0:80 --master -w main:app