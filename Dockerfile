FROM alpine:3.24

RUN adduser -D -H -u 10001 appuser
USER appuser

CMD ["sh", "-c", "echo 'sig-verify-container running' && sleep 3600"]
