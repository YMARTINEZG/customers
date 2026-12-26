FROM registry.access.redhat.com/ubi8/ubi-minimal:latest

LABEL version="2.0" \
      description="this is Dockerfile app" \
      maintainer="Red hat Trainning training@redhat.com"

USER root

RUN microdnf install -y python3 && \
    microdnf clean all && \
    mkdir -p /app && \
    echo "Hello parent Container without any URL!" > /app/index.html

ENV DOCROOT=/app

#ONBUILD COPY /src ${DOCROOT}

ONBUILD ADD https://github.com/YMARTINEZG/sigomUI.git#v1.0.0:docs ${DOCROOT}
EXPOSE 8080
USER 1001

WORKDIR /app
CMD ["python3", "-m", "http.server", "8080"]