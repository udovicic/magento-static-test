FROM php:8.1-alpine

MAINTAINER udovicic <udovicic.stjepan@gmail.com>

ADD toolset /toolset
ENV PATH="/toolset/vendor/bin:${PATH}"
RUN echo "[PHP]" > /usr/local/etc/php/conf.d/memory.ini; echo "memory_limit = -1" >> /usr/local/etc/php/conf.d/memory.ini
RUN phpcs --config-set installed_paths ./../../magento/marketplace-eqp,./../../../custom-standards,./../../magento/magento-coding-standard,./../../sirbrillig/phpcs-variable-analysis,./../../phpcompatibility/php-compatibility
RUN rm -rf /var/cache/apk/* /var/tmp/* /tmp/*

VOLUME ["/project"]
WORKDIR /project

ENTRYPOINT ["phpcs"]
CMD ["--version"]
