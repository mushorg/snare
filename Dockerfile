FROM python:3.11.9-alpine3.19

RUN apk -U --no-cache add git build-base && \
    rm -rf /root/* && \
    rm -rf /tmp/* /var/tmp/* && \
    rm -rf /var/cache/apk/*
RUN pip3 install --no-cache-dir -U pip setuptools
ADD requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

RUN addgroup -g 2000 snare && \
    adduser -S -s /bin/ash -u 2000 -D -g 2000 snare

WORKDIR /app

ADD . .
RUN python3 setup.py install

ARG PAGE_URL=cobham
ENV PAGE_URL $PAGE_URL

USER snare:snare
CMD snare --debug true --tanner tanner --no-dorks true --auto-update false --server-header "Micro Digital Web Server" --host-ip 0.0.0.0 --port 80 --path / --page-dir "$PAGE_URL"