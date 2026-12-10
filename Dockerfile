FROM lsiobase/alpine:3.23@sha256:1a693c8d9057a3a8d01711c0d89f5d53c26fbd4497ace71fd6c9cdeee2fcb6f1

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
