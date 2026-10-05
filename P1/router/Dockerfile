FROM alpine:latest

RUN apk update && apk add --no-cache frr busybox tini iproute2 bridge-utils tcpdump

RUN sed -i \
    -e 's/^bgpd=no/bgpd=yes/' \
    -e 's/^ospfd=no/ospfd=yes/' \
    -e 's/^isisd=no/isisd=yes/' \
    /etc/frr/daemons

RUN mkdir -p /var/run/frr && \
    touch /etc/frr/zebra.conf /etc/frr/bgpd.conf /etc/frr/ospfd.conf /etc/frr/isisd.conf /etc/frr/vtysh.conf && \
    chown -R frr:frr /etc/frr/ /var/run/frr/

RUN echo '#!/bin/sh' > /usr/lib/frr/docker-start && \
    echo '/usr/lib/frr/zebra -d -F traditional -A 127.0.0.1 -s 90000' >> /usr/lib/frr/docker-start && \
    echo '/usr/lib/frr/bgpd -d -F traditional -A 127.0.0.1' >> /usr/lib/frr/docker-start && \
    echo '/usr/lib/frr/ospfd -d -F traditional -A 127.0.0.1' >> /usr/lib/frr/docker-start && \
    echo '/usr/lib/frr/isisd -d -F traditional -A 127.0.0.1' >> /usr/lib/frr/docker-start && \
    echo 'exec /bin/sh' >> /usr/lib/frr/docker-start && \
    chmod +x /usr/lib/frr/docker-start

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/usr/lib/frr/docker-start"]