FROM lsiobase/alpine:3.25@sha256:3f24289803ab07ed1a6326031e1580dd8ee3770b0f4731d3b75e3549805202fa

ENV \
	USE_SASL= \
        USE_SASLAUTHD=no \
	USE_DKIM= \
	USE_TLS= \
	MYHOSTNAME= \
	MYORIGIN= \
	MYDESTINATION= \
        MASQUERADE_DOMAINS= \
        SMTPD_TLS_SECURITY_LEVEL= \
	BOUNCE_QUEUE_LIFETIME= \
	INET_PROTOCOLS= \
	RELAYHOST=

# Add configuration files
COPY --chmod=u=rwX,go=rX root /

# Set up
RUN \
    echo "*** Upgrade base image packages ****" && \
    apk upgrade --no-cache && \
    echo "*** Install required packages ****" && \
    apk add --no-cache postfix \
        postfix-doc \
        cyrus-sasl \
        cyrus-sasl-login \
        rsync \
        opendkim \
        opendkim-utils \
        inotify-tools \
        ca-certificates

EXPOSE 25
EXPOSE 465

VOLUME /config
