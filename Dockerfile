FROM lsiobase/alpine:3.25@sha256:9cf9f19db4a616d51a55899584f19932464f5c9323b315041dea25427f2848cd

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
